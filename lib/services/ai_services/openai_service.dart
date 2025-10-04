import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../models/chat_message.dart';
import '../../models/conversation.dart';
import '../../core/constants/api_endpoints.dart';
import 'base_ai_service.dart';

class OpenAIService implements BaseAIService {
  late Dio _dio;
  String? _apiKey;
  bool _isInitialized = false;

  // Model pricing (per 1K tokens)
  static const Map<String, double> _modelPricing = {
    'gpt-4': 0.03,
    'gpt-4-turbo': 0.01,
    'gpt-3.5-turbo': 0.002,
  };

  @override
  String get serviceId => 'chatgpt';

  @override
  String get serviceName => 'ChatGPT';

  @override
  bool get requiresApiKey => true;

  @override
  bool get supportsStreaming => true;

  @override
  bool get supportsWebView => false;

  @override
  Future<void> initialize(String? apiKey) async {
    if (apiKey == null || apiKey.isEmpty) {
      throw AIServiceException(
        'API key is required for OpenAI service',
        code: 'MISSING_API_KEY',
      );
    }

    _apiKey = apiKey;
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.openAIBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 120),
      headers: ApiEndpoints.getOpenAIHeaders(apiKey),
    ));

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
    ));

    _isInitialized = true;
  }

  @override
  bool isConfigured() => _isInitialized && _apiKey != null;

  @override
  Future<ChatMessage> sendMessage({
    required String message,
    required String conversationId,
    List<ChatMessage>? conversationHistory,
    ConversationSettings? settings,
    List<MessageAttachment>? attachments,
  }) async {
    if (!isConfigured()) {
      throw AIServiceException(
        'Service not initialized. Call initialize() first.',
        code: 'NOT_INITIALIZED',
      );
    }

    try {
      final messages = _buildMessageHistory(message, conversationHistory, settings);
      final requestBody = _buildRequestBody(messages, settings);

      final response = await _dio.post(
        ApiEndpoints.openAIChatCompletions,
        data: requestBody,
      );

      return _parseResponse(response.data, conversationId);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw AIServiceException(
        'Unexpected error: ${e.toString()}',
        originalError: e,
      );
    }
  }

  @override
  Stream<ChatMessage> sendMessageStream({
    required String message,
    required String conversationId,
    List<ChatMessage>? conversationHistory,
    ConversationSettings? settings,
    List<MessageAttachment>? attachments,
  }) async* {
    if (!isConfigured()) {
      throw AIServiceException(
        'Service not initialized. Call initialize() first.',
        code: 'NOT_INITIALIZED',
      );
    }

    try {
      final messages = _buildMessageHistory(message, conversationHistory, settings);
      final requestBody = _buildRequestBody(messages, settings, stream: true);

      final response = await _dio.post(
        ApiEndpoints.openAIChatCompletions,
        data: requestBody,
        options: Options(
          responseType: ResponseType.stream,
        ),
      );

      String accumulatedContent = '';
      final streamController = StreamController<ChatMessage>();

      (response.data as ResponseBody).stream
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
        (line) {
          if (line.startsWith('data: ')) {
            final data = line.substring(6);
            if (data == '[DONE]') {
              streamController.close();
              return;
            }

            try {
              final json = jsonDecode(data);
              final delta = json['choices'][0]['delta'];
              final content = delta['content'];

              if (content != null) {
                accumulatedContent += content;
                streamController.add(ChatMessage(
                  conversationId: conversationId,
                  role: MessageRole.assistant,
                  content: accumulatedContent,
                  status: MessageStatus.streaming,
                ));
              }
            } catch (e) {
              // Skip malformed chunks
            }
          }
        },
        onError: (error) {
          streamController.addError(AIServiceException(
            'Stream error: ${error.toString()}',
            originalError: error,
          ));
        },
        onDone: () {
          if (!streamController.isClosed) {
            streamController.close();
          }
        },
      );

      yield* streamController.stream;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw AIServiceException(
        'Stream error: ${e.toString()}',
        originalError: e,
      );
    }
  }

  @override
  Future<List<String>> getAvailableModels() async {
    if (!isConfigured()) {
      throw AIServiceException(
        'Service not initialized',
        code: 'NOT_INITIALIZED',
      );
    }

    try {
      final response = await _dio.get(ApiEndpoints.openAIModels);
      final data = response.data as Map<String, dynamic>;
      final models = data['data'] as List;

      return models
          .where((model) => model['id'].toString().startsWith('gpt-'))
          .map((model) => model['id'] as String)
          .toList();
    } catch (e) {
      // Return default models if API call fails
      return ['gpt-4', 'gpt-4-turbo', 'gpt-3.5-turbo'];
    }
  }

  @override
  Future<bool> validateApiKey(String apiKey) async {
    try {
      final tempDio = Dio(BaseOptions(
        baseUrl: ApiEndpoints.openAIBaseUrl,
        headers: ApiEndpoints.getOpenAIHeaders(apiKey),
      ));

      final response = await tempDio.get(ApiEndpoints.openAIModels);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<double> estimateCost({
    required String message,
    String? model,
    List<ChatMessage>? conversationHistory,
  }) async {
    final selectedModel = model ?? 'gpt-3.5-turbo';
    final pricePerToken = _modelPricing[selectedModel] ?? 0.002;

    // Rough estimation: ~4 chars per token
    final estimatedTokens = (message.length / 4).ceil();
    final historyTokens = conversationHistory?.fold(
          0,
          (sum, msg) => sum + (msg.content.length / 4).ceil(),
        ) ??
        0;

    final totalTokens = estimatedTokens + historyTokens;
    return (totalTokens / 1000) * pricePerToken;
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    // OpenAI doesn't support request cancellation via API
    // This would typically be handled by canceling the Dio request
  }

  @override
  Future<void> dispose() async {
    _dio.close();
    _isInitialized = false;
    _apiKey = null;
  }

  // Helper methods

  List<Map<String, String>> _buildMessageHistory(
    String message,
    List<ChatMessage>? history,
    ConversationSettings? settings,
  ) {
    final messages = <Map<String, String>>[];

    // Add system prompt if provided
    if (settings?.systemPrompt != null && settings!.systemPrompt!.isNotEmpty) {
      messages.add({
        'role': 'system',
        'content': settings.systemPrompt!,
      });
    }

    // Add conversation history
    if (history != null) {
      for (final msg in history) {
        messages.add({
          'role': msg.role.name,
          'content': msg.content,
        });
      }
    }

    // Add current message
    messages.add({
      'role': 'user',
      'content': message,
    });

    return messages;
  }

  Map<String, dynamic> _buildRequestBody(
    List<Map<String, String>> messages,
    ConversationSettings? settings, {
    bool stream = false,
  }) {
    return {
      'model': 'gpt-3.5-turbo',
      'messages': messages,
      'temperature': settings?.temperature ?? 0.7,
      'max_tokens': settings?.maxTokens ?? 4096,
      'top_p': settings?.topP ?? 1.0,
      'frequency_penalty': settings?.frequencyPenalty ?? 0.0,
      'presence_penalty': settings?.presencePenalty ?? 0.0,
      if (settings?.stopSequences != null) 'stop': settings!.stopSequences,
      'stream': stream,
    };
  }

  ChatMessage _parseResponse(Map<String, dynamic> data, String conversationId) {
    final choice = data['choices'][0];
    final message = choice['message'];
    final content = message['content'] as String;
    final usage = data['usage'];

    return ChatMessage(
      conversationId: conversationId,
      role: MessageRole.assistant,
      content: content,
      status: MessageStatus.sent,
      tokenCount: usage?['total_tokens'] as int?,
      metadata: {
        'model': data['model'],
        'finish_reason': choice['finish_reason'],
        'prompt_tokens': usage?['prompt_tokens'],
        'completion_tokens': usage?['completion_tokens'],
      },
    );
  }

  AIServiceException _handleDioError(DioException e) {
    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final data = e.response!.data;

      String message = 'Request failed';
      String? code;

      if (data is Map && data.containsKey('error')) {
        message = data['error']['message'] ?? message;
        code = data['error']['code'];
      }

      if (statusCode == 401) {
        message = 'Invalid API key';
        code = 'INVALID_API_KEY';
      } else if (statusCode == 429) {
        message = 'Rate limit exceeded';
        code = 'RATE_LIMIT';
      } else if (statusCode == 500) {
        message = 'OpenAI server error';
        code = 'SERVER_ERROR';
      }

      return AIServiceException(message, code: code, originalError: e);
    }

    return AIServiceException(
      'Network error: ${e.message}',
      code: 'NETWORK_ERROR',
      originalError: e,
    );
  }
}
