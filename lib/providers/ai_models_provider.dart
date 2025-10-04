import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/colors.dart';
import '../models/ai_model.dart';
import '../models/user_settings.dart' as models;
import 'settings_provider.dart' as settings;

/// Provider for available AI models
final aiModelsProvider = Provider<List<AIModel>>((ref) {
  return AppConstants.supportedAIModels.map((config) {
    return AIModel(
      id: config.id,
      name: config.name,
      provider: config.provider,
      description: config.description,
      type: _getModelType(config.id),
      logoPath: config.logoPath,
      brandColor: AppColors.getModelColor(config.id),
      capabilities: _getCapabilities(config.id),
      supportedModels: config.models,
      requiresApiKey: config.requiresApiKey,
      supportsWebView: config.supportsWebView,
    );
  }).toList();
});

/// Provider for a specific AI model by ID
final aiModelProvider = Provider.family<AIModel?, String>((ref, modelId) {
  final models = ref.watch(aiModelsProvider);
  try {
    return models.firstWhere((model) => model.id == modelId);
  } catch (e) {
    return null;
  }
});

/// Provider for active (configured) AI models
final activeAIModelsProvider = Provider<List<AIModel>>((ref) {
  final allModels = ref.watch(aiModelsProvider);
  final settings = ref.watch(userSettingsProvider);

  return allModels.where((model) {
    if (!model.requiresApiKey) return true;
    return settings.hasApiKey(model.id);
  }).toList();
});

/// Provider for AI model count
final aiModelCountProvider = Provider<int>((ref) {
  return ref.watch(aiModelsProvider).length;
});

/// Provider for active model count
final activeModelCountProvider = Provider<int>((ref) {
  return ref.watch(activeAIModelsProvider).length;
});

// Helper functions
AIModelType _getModelType(String id) {
  switch (id.toLowerCase()) {
    case 'chatgpt':
      return AIModelType.chatGPT;
    case 'claude':
      return AIModelType.claude;
    case 'gemini':
      return AIModelType.gemini;
    case 'copilot':
      return AIModelType.copilot;
    case 'perplexity':
      return AIModelType.perplexity;
    case 'mistral':
      return AIModelType.mistral;
    default:
      return AIModelType.chatGPT;
  }
}

List<AICapability> _getCapabilities(String id) {
  switch (id.toLowerCase()) {
    case 'chatgpt':
      return [
        AICapability.textGeneration,
        AICapability.codeAssistance,
        AICapability.imageGeneration,
      ];
    case 'claude':
      return [
        AICapability.textGeneration,
        AICapability.longContext,
        AICapability.documentAnalysis,
        AICapability.codeAssistance,
      ];
    case 'gemini':
      return [
        AICapability.textGeneration,
        AICapability.multimodal,
        AICapability.codeAssistance,
      ];
    case 'copilot':
      return [
        AICapability.textGeneration,
        AICapability.webSearch,
        AICapability.realTimeData,
      ];
    case 'perplexity':
      return [
        AICapability.textGeneration,
        AICapability.webSearch,
        AICapability.realTimeData,
      ];
    case 'mistral':
      return [
        AICapability.textGeneration,
        AICapability.codeAssistance,
      ];
    default:
      return [AICapability.textGeneration];
  }
}

// Use the actual settings provider
final userSettingsProvider = Provider<models.UserSettings>((ref) {
  final settingsAsync = ref.watch(settings.settingsProvider);
  return settingsAsync.when(
    data: (settings) => settings,
    loading: () => const models.UserSettings(),
    error: (_, __) => const models.UserSettings(),
  );
});
