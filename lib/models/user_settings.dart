import 'package:flutter/material.dart';

class UserSettings {
  final ThemeMode themeMode;
  final bool enableAnimations;
  final bool enableHapticFeedback;
  final bool enableNotifications;
  final String defaultAIModel;
  final String? defaultSelectedModel;
  final Map<String, String> apiKeys;
  final ConversationDefaults conversationDefaults;
  final UIPreferences uiPreferences;
  final PrivacySettings privacySettings;

  const UserSettings({
    this.themeMode = ThemeMode.system,
    this.enableAnimations = true,
    this.enableHapticFeedback = true,
    this.enableNotifications = true,
    this.defaultAIModel = 'chatgpt',
    this.defaultSelectedModel,
    Map<String, String>? apiKeys,
    ConversationDefaults? conversationDefaults,
    UIPreferences? uiPreferences,
    PrivacySettings? privacySettings,
  })  : apiKeys = apiKeys ?? const {},
        conversationDefaults = conversationDefaults ?? const ConversationDefaults(),
        uiPreferences = uiPreferences ?? const UIPreferences(),
        privacySettings = privacySettings ?? const PrivacySettings();

  bool hasApiKey(String modelId) {
    return apiKeys.containsKey(modelId) && apiKeys[modelId]!.isNotEmpty;
  }

  String? getApiKey(String modelId) {
    return apiKeys[modelId];
  }

  UserSettings copyWith({
    ThemeMode? themeMode,
    bool? enableAnimations,
    bool? enableHapticFeedback,
    bool? enableNotifications,
    String? defaultAIModel,
    String? defaultSelectedModel,
    Map<String, String>? apiKeys,
    ConversationDefaults? conversationDefaults,
    UIPreferences? uiPreferences,
    PrivacySettings? privacySettings,
  }) {
    return UserSettings(
      themeMode: themeMode ?? this.themeMode,
      enableAnimations: enableAnimations ?? this.enableAnimations,
      enableHapticFeedback: enableHapticFeedback ?? this.enableHapticFeedback,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      defaultAIModel: defaultAIModel ?? this.defaultAIModel,
      defaultSelectedModel: defaultSelectedModel ?? this.defaultSelectedModel,
      apiKeys: apiKeys ?? this.apiKeys,
      conversationDefaults: conversationDefaults ?? this.conversationDefaults,
      uiPreferences: uiPreferences ?? this.uiPreferences,
      privacySettings: privacySettings ?? this.privacySettings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'themeMode': themeMode.name,
      'enableAnimations': enableAnimations,
      'enableHapticFeedback': enableHapticFeedback,
      'enableNotifications': enableNotifications,
      'defaultAIModel': defaultAIModel,
      'defaultSelectedModel': defaultSelectedModel,
      'apiKeys': apiKeys,
      'conversationDefaults': conversationDefaults.toJson(),
      'uiPreferences': uiPreferences.toJson(),
      'privacySettings': privacySettings.toJson(),
    };
  }

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      themeMode: ThemeMode.values.firstWhere(
        (e) => e.name == json['themeMode'],
        orElse: () => ThemeMode.system,
      ),
      enableAnimations: json['enableAnimations'] as bool? ?? true,
      enableHapticFeedback: json['enableHapticFeedback'] as bool? ?? true,
      enableNotifications: json['enableNotifications'] as bool? ?? true,
      defaultAIModel: json['defaultAIModel'] as String? ?? 'chatgpt',
      defaultSelectedModel: json['defaultSelectedModel'] as String?,
      apiKeys: Map<String, String>.from(json['apiKeys'] as Map? ?? {}),
      conversationDefaults: ConversationDefaults.fromJson(
        json['conversationDefaults'] as Map<String, dynamic>? ?? {},
      ),
      uiPreferences: UIPreferences.fromJson(
        json['uiPreferences'] as Map<String, dynamic>? ?? {},
      ),
      privacySettings: PrivacySettings.fromJson(
        json['privacySettings'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}

class ConversationDefaults {
  final double temperature;
  final int maxTokens;
  final bool enableStreaming;
  final bool saveHistory;
  final String? systemPrompt;

  const ConversationDefaults({
    this.temperature = 0.7,
    this.maxTokens = 4096,
    this.enableStreaming = true,
    this.saveHistory = true,
    this.systemPrompt,
  });

  ConversationDefaults copyWith({
    double? temperature,
    int? maxTokens,
    bool? enableStreaming,
    bool? saveHistory,
    String? systemPrompt,
  }) {
    return ConversationDefaults(
      temperature: temperature ?? this.temperature,
      maxTokens: maxTokens ?? this.maxTokens,
      enableStreaming: enableStreaming ?? this.enableStreaming,
      saveHistory: saveHistory ?? this.saveHistory,
      systemPrompt: systemPrompt ?? this.systemPrompt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'maxTokens': maxTokens,
      'enableStreaming': enableStreaming,
      'saveHistory': saveHistory,
      'systemPrompt': systemPrompt,
    };
  }

  factory ConversationDefaults.fromJson(Map<String, dynamic> json) {
    return ConversationDefaults(
      temperature: json['temperature'] as double? ?? 0.7,
      maxTokens: json['maxTokens'] as int? ?? 4096,
      enableStreaming: json['enableStreaming'] as bool? ?? true,
      saveHistory: json['saveHistory'] as bool? ?? true,
      systemPrompt: json['systemPrompt'] as String?,
    );
  }
}

class UIPreferences {
  final double fontSize;
  final bool compactMode;
  final bool showTimestamps;
  final bool showTokenCount;
  final bool enableCodeHighlighting;
  final bool enableMarkdownRendering;
  final String dateFormat;
  final String timeFormat;

  const UIPreferences({
    this.fontSize = 14.0,
    this.compactMode = false,
    this.showTimestamps = true,
    this.showTokenCount = false,
    this.enableCodeHighlighting = true,
    this.enableMarkdownRendering = true,
    this.dateFormat = 'MMM d, yyyy',
    this.timeFormat = 'HH:mm',
  });

  UIPreferences copyWith({
    double? fontSize,
    bool? compactMode,
    bool? showTimestamps,
    bool? showTokenCount,
    bool? enableCodeHighlighting,
    bool? enableMarkdownRendering,
    String? dateFormat,
    String? timeFormat,
  }) {
    return UIPreferences(
      fontSize: fontSize ?? this.fontSize,
      compactMode: compactMode ?? this.compactMode,
      showTimestamps: showTimestamps ?? this.showTimestamps,
      showTokenCount: showTokenCount ?? this.showTokenCount,
      enableCodeHighlighting: enableCodeHighlighting ?? this.enableCodeHighlighting,
      enableMarkdownRendering: enableMarkdownRendering ?? this.enableMarkdownRendering,
      dateFormat: dateFormat ?? this.dateFormat,
      timeFormat: timeFormat ?? this.timeFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontSize': fontSize,
      'compactMode': compactMode,
      'showTimestamps': showTimestamps,
      'showTokenCount': showTokenCount,
      'enableCodeHighlighting': enableCodeHighlighting,
      'enableMarkdownRendering': enableMarkdownRendering,
      'dateFormat': dateFormat,
      'timeFormat': timeFormat,
    };
  }

  factory UIPreferences.fromJson(Map<String, dynamic> json) {
    return UIPreferences(
      fontSize: json['fontSize'] as double? ?? 14.0,
      compactMode: json['compactMode'] as bool? ?? false,
      showTimestamps: json['showTimestamps'] as bool? ?? true,
      showTokenCount: json['showTokenCount'] as bool? ?? false,
      enableCodeHighlighting: json['enableCodeHighlighting'] as bool? ?? true,
      enableMarkdownRendering: json['enableMarkdownRendering'] as bool? ?? true,
      dateFormat: json['dateFormat'] as String? ?? 'MMM d, yyyy',
      timeFormat: json['timeFormat'] as String? ?? 'HH:mm',
    );
  }
}

class PrivacySettings {
  final bool saveConversations;
  final bool shareAnalytics;
  final bool enableTelemetry;
  final int conversationRetentionDays;
  final bool encryptLocalData;

  const PrivacySettings({
    this.saveConversations = true,
    this.shareAnalytics = false,
    this.enableTelemetry = false,
    this.conversationRetentionDays = 30,
    this.encryptLocalData = false,
  });

  PrivacySettings copyWith({
    bool? saveConversations,
    bool? shareAnalytics,
    bool? enableTelemetry,
    int? conversationRetentionDays,
    bool? encryptLocalData,
  }) {
    return PrivacySettings(
      saveConversations: saveConversations ?? this.saveConversations,
      shareAnalytics: shareAnalytics ?? this.shareAnalytics,
      enableTelemetry: enableTelemetry ?? this.enableTelemetry,
      conversationRetentionDays: conversationRetentionDays ?? this.conversationRetentionDays,
      encryptLocalData: encryptLocalData ?? this.encryptLocalData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'saveConversations': saveConversations,
      'shareAnalytics': shareAnalytics,
      'enableTelemetry': enableTelemetry,
      'conversationRetentionDays': conversationRetentionDays,
      'encryptLocalData': encryptLocalData,
    };
  }

  factory PrivacySettings.fromJson(Map<String, dynamic> json) {
    return PrivacySettings(
      saveConversations: json['saveConversations'] as bool? ?? true,
      shareAnalytics: json['shareAnalytics'] as bool? ?? false,
      enableTelemetry: json['enableTelemetry'] as bool? ?? false,
      conversationRetentionDays: json['conversationRetentionDays'] as int? ?? 30,
      encryptLocalData: json['encryptLocalData'] as bool? ?? false,
    );
  }
}
