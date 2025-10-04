import 'package:flutter/material.dart';

enum AIModelType {
  chatGPT,
  claude,
  gemini,
  copilot,
  perplexity,
  mistral,
  cohere,
  huggingface,
}

enum AICapability {
  textGeneration,
  codeAssistance,
  imageGeneration,
  documentAnalysis,
  webSearch,
  multimodal,
  longContext,
  realTimeData,
}

class AIModel {
  final String id;
  final String name;
  final String provider;
  final String description;
  final AIModelType type;
  final String logoPath;
  final Color brandColor;
  final List<AICapability> capabilities;
  final List<String> supportedModels;
  final bool requiresApiKey;
  final bool supportsWebView;
  final bool supportsStreaming;
  final int maxTokens;
  final double costPerToken;
  final String? websiteUrl;
  final bool isActive;

  const AIModel({
    required this.id,
    required this.name,
    required this.provider,
    required this.description,
    required this.type,
    required this.logoPath,
    required this.brandColor,
    required this.capabilities,
    required this.supportedModels,
    this.requiresApiKey = true,
    this.supportsWebView = false,
    this.supportsStreaming = true,
    this.maxTokens = 4096,
    this.costPerToken = 0.0,
    this.websiteUrl,
    this.isActive = true,
  });

  bool hasCapability(AICapability capability) {
    return capabilities.contains(capability);
  }

  String get capabilityString {
    return capabilities.map((c) => c.name).join(', ');
  }

  AIModel copyWith({
    String? id,
    String? name,
    String? provider,
    String? description,
    AIModelType? type,
    String? logoPath,
    Color? brandColor,
    List<AICapability>? capabilities,
    List<String>? supportedModels,
    bool? requiresApiKey,
    bool? supportsWebView,
    bool? supportsStreaming,
    int? maxTokens,
    double? costPerToken,
    String? websiteUrl,
    bool? isActive,
  }) {
    return AIModel(
      id: id ?? this.id,
      name: name ?? this.name,
      provider: provider ?? this.provider,
      description: description ?? this.description,
      type: type ?? this.type,
      logoPath: logoPath ?? this.logoPath,
      brandColor: brandColor ?? this.brandColor,
      capabilities: capabilities ?? this.capabilities,
      supportedModels: supportedModels ?? this.supportedModels,
      requiresApiKey: requiresApiKey ?? this.requiresApiKey,
      supportsWebView: supportsWebView ?? this.supportsWebView,
      supportsStreaming: supportsStreaming ?? this.supportsStreaming,
      maxTokens: maxTokens ?? this.maxTokens,
      costPerToken: costPerToken ?? this.costPerToken,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'provider': provider,
      'description': description,
      'type': type.name,
      'logoPath': logoPath,
      'brandColor': brandColor.value,
      'capabilities': capabilities.map((c) => c.name).toList(),
      'supportedModels': supportedModels,
      'requiresApiKey': requiresApiKey,
      'supportsWebView': supportsWebView,
      'supportsStreaming': supportsStreaming,
      'maxTokens': maxTokens,
      'costPerToken': costPerToken,
      'websiteUrl': websiteUrl,
      'isActive': isActive,
    };
  }

  factory AIModel.fromJson(Map<String, dynamic> json) {
    return AIModel(
      id: json['id'] as String,
      name: json['name'] as String,
      provider: json['provider'] as String,
      description: json['description'] as String,
      type: AIModelType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => AIModelType.chatGPT,
      ),
      logoPath: json['logoPath'] as String,
      brandColor: Color(json['brandColor'] as int),
      capabilities: (json['capabilities'] as List)
          .map((c) => AICapability.values.firstWhere(
                (e) => e.name == c,
                orElse: () => AICapability.textGeneration,
              ))
          .toList(),
      supportedModels: List<String>.from(json['supportedModels'] as List),
      requiresApiKey: json['requiresApiKey'] as bool? ?? true,
      supportsWebView: json['supportsWebView'] as bool? ?? false,
      supportsStreaming: json['supportsStreaming'] as bool? ?? true,
      maxTokens: json['maxTokens'] as int? ?? 4096,
      costPerToken: json['costPerToken'] as double? ?? 0.0,
      websiteUrl: json['websiteUrl'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );
  }
}

// Extension for AICapability
extension AICapabilityExtension on AICapability {
  String get displayName {
    switch (this) {
      case AICapability.textGeneration:
        return 'Text Generation';
      case AICapability.codeAssistance:
        return 'Code Assistance';
      case AICapability.imageGeneration:
        return 'Image Generation';
      case AICapability.documentAnalysis:
        return 'Document Analysis';
      case AICapability.webSearch:
        return 'Web Search';
      case AICapability.multimodal:
        return 'Multimodal';
      case AICapability.longContext:
        return 'Long Context';
      case AICapability.realTimeData:
        return 'Real-time Data';
    }
  }

  IconData get icon {
    switch (this) {
      case AICapability.textGeneration:
        return Icons.text_fields;
      case AICapability.codeAssistance:
        return Icons.code;
      case AICapability.imageGeneration:
        return Icons.image;
      case AICapability.documentAnalysis:
        return Icons.description;
      case AICapability.webSearch:
        return Icons.search;
      case AICapability.multimodal:
        return Icons.auto_awesome;
      case AICapability.longContext:
        return Icons.subject;
      case AICapability.realTimeData:
        return Icons.sync;
    }
  }
}
