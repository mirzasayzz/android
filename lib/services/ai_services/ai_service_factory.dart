import 'base_ai_service.dart';
import 'openai_service.dart';
import 'claude_service.dart';

/// Factory for creating AI service instances
class AIServiceFactory {
  static final Map<String, BaseAIService> _instances = {};

  /// Get or create a service instance for the given service ID
  static BaseAIService getService(String serviceId) {
    if (_instances.containsKey(serviceId)) {
      return _instances[serviceId]!;
    }

    final service = _createService(serviceId);
    _instances[serviceId] = service;
    return service;
  }

  /// Create a new service instance without caching
  static BaseAIService createService(String serviceId) {
    return _createService(serviceId);
  }

  /// Check if a service instance exists
  static bool hasService(String serviceId) {
    return _instances.containsKey(serviceId);
  }

  /// Remove a service instance
  static Future<void> removeService(String serviceId) async {
    if (_instances.containsKey(serviceId)) {
      await _instances[serviceId]!.dispose();
      _instances.remove(serviceId);
    }
  }

  /// Clear all service instances
  static Future<void> clearAll() async {
    for (final service in _instances.values) {
      await service.dispose();
    }
    _instances.clear();
  }

  /// Initialize a service with API key
  static Future<BaseAIService> initializeService(
    String serviceId,
    String apiKey,
  ) async {
    final service = getService(serviceId);
    await service.initialize(apiKey);
    return service;
  }

  // Private helper to create service instances
  static BaseAIService _createService(String serviceId) {
    switch (serviceId.toLowerCase()) {
      case 'chatgpt':
      case 'openai':
        return OpenAIService();

      case 'claude':
      case 'anthropic':
        return ClaudeService();

      case 'gemini':
      case 'google':
        // TODO: Implement GeminiService
        throw UnimplementedError('Gemini service not yet implemented');

      case 'copilot':
      case 'microsoft':
        // TODO: Implement CopilotService (WebView-based)
        throw UnimplementedError('Copilot service not yet implemented');

      case 'perplexity':
        // TODO: Implement PerplexityService
        throw UnimplementedError('Perplexity service not yet implemented');

      case 'mistral':
        // TODO: Implement MistralService
        throw UnimplementedError('Mistral service not yet implemented');

      default:
        throw AIServiceException(
          'Unknown service: $serviceId',
          code: 'UNKNOWN_SERVICE',
        );
    }
  }

  /// Get list of all available service IDs
  static List<String> getAvailableServices() {
    return [
      'chatgpt',
      'claude',
      // 'gemini',
      // 'copilot',
      // 'perplexity',
      // 'mistral',
    ];
  }

  /// Get list of services that are currently initialized
  static List<String> getInitializedServices() {
    return _instances.entries
        .where((entry) => entry.value.isConfigured())
        .map((entry) => entry.key)
        .toList();
  }
}
