import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_settings.dart';
import '../services/storage/local_storage_service.dart';

/// Provider for local storage service
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  throw UnimplementedError('LocalStorageService must be initialized');
});

/// State notifier for user settings
class SettingsNotifier extends StateNotifier<AsyncValue<UserSettings>> {
  final LocalStorageService _storageService;

  SettingsNotifier(this._storageService) : super(const AsyncValue.loading()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final settings = await _storageService.getUserSettings();
      state = AsyncValue.data(settings);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateSettings(UserSettings settings) async {
    state = const AsyncValue.loading();
    try {
      await _storageService.saveUserSettings(settings);
      state = AsyncValue.data(settings);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateThemeMode(ThemeMode themeMode) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      await updateSettings(settings.copyWith(themeMode: themeMode));
    }
  }

  Future<void> updateAnimations(bool enabled) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      await updateSettings(settings.copyWith(enableAnimations: enabled));
    }
  }

  Future<void> updateHapticFeedback(bool enabled) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      await updateSettings(settings.copyWith(enableHapticFeedback: enabled));
    }
  }

  Future<void> updateDefaultModel(String modelId) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      await updateSettings(settings.copyWith(defaultAIModel: modelId));
    }
  }

  Future<void> saveApiKey(String modelId, String apiKey) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      final apiKeys = Map<String, String>.from(settings.apiKeys);
      apiKeys[modelId] = apiKey;
      await updateSettings(settings.copyWith(apiKeys: apiKeys));
    }
  }

  Future<void> removeApiKey(String modelId) async {
    final settings = state.valueOrNull;
    if (settings != null) {
      final apiKeys = Map<String, String>.from(settings.apiKeys);
      apiKeys.remove(modelId);
      await updateSettings(settings.copyWith(apiKeys: apiKeys));
    }
  }

  Future<void> resetToDefaults() async {
    await updateSettings(const UserSettings());
  }
}

/// Provider for settings state
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<UserSettings>>((ref) {
  throw UnimplementedError('SettingsProvider must be overridden');
});

/// Provider for current theme mode
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.when(
    data: (settings) => settings.themeMode,
    loading: () => ThemeMode.system,
    error: (_, __) => ThemeMode.system,
  );
});

/// Provider for animations enabled
final animationsEnabledProvider = Provider<bool>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.when(
    data: (settings) => settings.enableAnimations,
    loading: () => true,
    error: (_, __) => true,
  );
});

/// Provider for API keys
final apiKeysProvider = Provider<Map<String, String>>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.when(
    data: (settings) => settings.apiKeys,
    loading: () => {},
    error: (_, __) => {},
  );
});

/// Provider to check if a specific model has an API key
final hasApiKeyProvider = Provider.family<bool, String>((ref, modelId) {
  final apiKeys = ref.watch(apiKeysProvider);
  return apiKeys.containsKey(modelId) && apiKeys[modelId]!.isNotEmpty;
});

/// Provider for default AI model
final defaultAIModelProvider = Provider<String>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.when(
    data: (settings) => settings.defaultAIModel,
    loading: () => 'chatgpt',
    error: (_, __) => 'chatgpt',
  );
});
