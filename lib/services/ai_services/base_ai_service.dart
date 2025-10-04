import 'dart:async';
import '../../models/chat_message.dart';
import '../../models/conversation.dart';

/// Base interface for all AI services
abstract class BaseAIService {
  /// Service identifier (e.g., 'chatgpt', 'claude')
  String get serviceId;

  /// Human-readable service name
  String get serviceName;

  /// Whether this service requires an API key
  bool get requiresApiKey;

  /// Whether this service supports streaming responses
  bool get supportsStreaming;

  /// Whether this service supports web view integration
  bool get supportsWebView;

  /// Initialize the service with API key if required
  Future<void> initialize(String? apiKey);

  /// Check if the service is properly configured
  bool isConfigured();

  /// Send a message and get a response
  Future<ChatMessage> sendMessage({
    required String message,
    required String conversationId,
    List<ChatMessage>? conversationHistory,
    ConversationSettings? settings,
    List<MessageAttachment>? attachments,
  });

  /// Send a message and stream the response
  Stream<ChatMessage> sendMessageStream({
    required String message,
    required String conversationId,
    List<ChatMessage>? conversationHistory,
    ConversationSettings? settings,
    List<MessageAttachment>? attachments,
  });

  /// Get available models for this service
  Future<List<String>> getAvailableModels();

  /// Validate API key
  Future<bool> validateApiKey(String apiKey);

  /// Estimate cost for a request
  Future<double> estimateCost({
    required String message,
    String? model,
    List<ChatMessage>? conversationHistory,
  });

  /// Cancel ongoing request
  Future<void> cancelRequest(String requestId);

  /// Clean up resources
  Future<void> dispose();
}

/// Exception thrown by AI services
class AIServiceException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AIServiceException(
    this.message, {
    this.code,
    this.originalError,
  });

  @override
  String toString() => 'AIServiceException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Response wrapper for AI services
class AIResponse {
  final String content;
  final String model;
  final int? tokensUsed;
  final double? cost;
  final Map<String, dynamic>? metadata;

  AIResponse({
    required this.content,
    required this.model,
    this.tokensUsed,
    this.cost,
    this.metadata,
  });
}

/// Service configuration
class ServiceConfig {
  final String apiKey;
  final String? baseUrl;
  final Duration timeout;
  final int maxRetries;
  final Map<String, String>? customHeaders;

  const ServiceConfig({
    required this.apiKey,
    this.baseUrl,
    this.timeout = const Duration(seconds: 30),
    this.maxRetries = 3,
    this.customHeaders,
  });
}
