import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../models/chat_message.dart';
import '../../models/conversation.dart';
import '../../core/constants/api_endpoints.dart';
import 'base_ai_service.dart';

class ClaudeService implements BaseAIService {
  late Dio _dio;
  String? _apiKey;
  bool _isInitialized = false;

  // Model pricing (per 1M tokens)
  static const Map<String, double> _modelPricing = {
    'claude-3-opus-20240229': 15.0,
    'claude-3.5-sonnet-20241022': 3.0,
    'claude-3-haiku-20240307': 0.25,
  };

  @override
  String get serviceId => 'claude';

  @override
  String get serviceName => 'Claude';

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
        'API key is required for Claude service',
        code: 'MISSING_API_KEY',
      );
    }

    _apiKey = apiKey;
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.claudeBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 120),
      headers: ApiEndpoints.getClaudeHeaders(apiKey),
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
      final messages = _buildMessageHistory(message, conversationHistory);
      final requestBody = _buildRequestBody(messages, settings);

      final response = await _dio.post(
        ApiEndpoints.claudeMessages,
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
      final messages = _buildMessageHistory(message, conversationHistory);
      final requestBody = _buildRequestBody(messages, settings, stream: true);

      final response = await _dio.post(
        ApiEndpoints.claudeMessages,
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

            try {
              final json = jsonDecode(data);
              final type = json['type'];

              if (type == 'content_block_delta') {
                final delta = json['delta'];
                if (delta['type'] == 'text_delta') {
                  final content = delta['text'];
                  if (content != null) {
                    accumulatedContent += content;
                    streamController.add(ChatMessage(
                      conversationId: conversationId,
                      role: MessageRole.assistant,
                      content: accumulatedContent,
                      status: MessageStatus.streaming,
                    ));
                  }
                }
              } else if (type == 'message_stop') {
                streamController.close();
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
    // Claude doesn't have a public models endpoint
    return [
      'claude-3.5-sonnet-20241022',
      'claude-3-opus-20240229',
      'claude-3-haiku-20240307',
    ];
  }

  @override
  Future<bool> validateApiKey(String apiKey) async {
    try {
      final tempDio = Dio(BaseOptions(
        baseUrl: ApiEndpoints.claudeBaseUrl,
        headers: ApiEndpoints.getClaudeHeaders(apiKey),
      ));

      // Try a minimal request to validate the key
      await tempDio.post(
        ApiEndpoints.claudeMessages,
        data: {
          'model': 'claude-3-haiku-20240307',
          'max_tokens': 1,
          'messages': [
            {'role': 'user', 'content': 'Hi'}
          ],
        },
      );
      return true;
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
    final selectedModel = model ?? 'claude-3.5-sonnet-20241022';
    final pricePerMillion = _modelPricing[selectedModel] ?? 3.0;

    // Rough estimation: ~4 chars per token
    final estimatedTokens = (message.length / 4).ceil();
    final historyTokens = conversationHistory?.fold(
          0,
          (sum, msg) => sum + (msg.content.length / 4).ceil(),
        ) ??
        0;

    final totalTokens = estimatedTokens + historyTokens;
    return (totalTokens / 1000000) * pricePerMillion;
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    // Claude doesn't support request cancellation via API
  }

  @override
  Future<void> dispose() async {
    _dio.close();
    _isInitialized = false;
    _apiKey = null;
  }

  // Helper methods

  List<Map<String, dynamic>> _buildMessageHistory(
    String message,
    List<ChatMessage>? history,
  ) {
    final messages = <Map<String, dynamic>>[];

    // Add conversation history
    if (history != null) {
      for (final msg in history) {
        if (msg.role != MessageRole.system) {
          messages.add({
            'role': msg.role.name,
            'content': msg.content,
          });
        }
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
    List<Map<String, dynamic>> messages,
    ConversationSettings? settings, {
    bool stream = false,
  }) {
    final body = <String, dynamic>{
      'model': 'claude-3.5-sonnet-20241022',
      'messages': messages,
      'max_tokens': settings?.maxTokens ?? 4096,
      'temperature': settings?.temperature ?? 0.7,
      'top_p': settings?.topP ?? 1.0,
      'stream': stream,
    };

    // Add system prompt if provided
    if (settings?.systemPrompt != null && settings!.systemPrompt!.isNotEmpty) {
      body['system'] = settings.systemPrompt;
    }

    // Add stop sequences if provided
    if (settings?.stopSequences != null && settings!.stopSequences!.isNotEmpty) {
      body['stop_sequences'] = settings.stopSequences;
    }

    return body;
  }

  ChatMessage _parseResponse(Map<String, dynamic> data, String conversationId) {
    final content = data['content'][0];
    final text = content['text'] as String;
    final usage = data['usage'];

    return ChatMessage(
      conversationId: conversationId,
      role: MessageRole.assistant,
      content: text,
      status: MessageStatus.sent,
      tokenCount: (usage?['input_tokens'] ?? 0) + (usage?['output_tokens'] ?? 0),
      metadata: {
        'model': data['model'],
        'stop_reason': data['stop_reason'],
        'input_tokens': usage?['input_tokens'],
        'output_tokens': usage?['output_tokens'],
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
        code = data['error']['type'];
      }

      if (statusCode == 401) {
        message = 'Invalid API key';
        code = 'INVALID_API_KEY';
      } else if (statusCode == 429) {
        message = 'Rate limit exceeded';
        code = 'RATE_LIMIT';
      } else if (statusCode == 529) {
        message = 'Claude is temporarily overloaded';
        code = 'OVERLOADED';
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
