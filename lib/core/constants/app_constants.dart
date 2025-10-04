class AppConstants {
  // App Info
  static const String appName = 'AppleAI Pro';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Unified AI Assistant Platform';

  // AI Models Configuration
  static const List<AIModelConfig> supportedAIModels = [
    AIModelConfig(
      id: 'chatgpt',
      name: 'ChatGPT',
      provider: 'OpenAI',
      description: 'Advanced conversational AI with GPT-4 and GPT-3.5-turbo',
      logoPath: 'assets/images/logos/openai.png',
      color: 0xFF10A37F,
      capabilities: [
        'Text Generation',
        'Code Assistance',
        'Analysis',
        'Creative Writing',
      ],
      models: ['gpt-4', 'gpt-3.5-turbo', 'gpt-4-turbo'],
      requiresApiKey: true,
    ),
    AIModelConfig(
      id: 'claude',
      name: 'Claude',
      provider: 'Anthropic',
      description: 'Constitutional AI assistant with advanced reasoning',
      logoPath: 'assets/images/logos/anthropic.png',
      color: 0xFFD97706,
      capabilities: [
        'Long Context',
        'Document Analysis',
        'Code Review',
        'Research',
      ],
      models: ['claude-3.5-sonnet', 'claude-3-haiku', 'claude-3-opus'],
      requiresApiKey: true,
    ),
    AIModelConfig(
      id: 'gemini',
      name: 'Gemini',
      provider: 'Google',
      description: 'Multimodal AI with vision and reasoning capabilities',
      logoPath: 'assets/images/logos/google.png',
      color: 0xFF4285F4,
      capabilities: [
        'Multimodal',
        'Vision',
        'Code Generation',
        'Data Analysis',
      ],
      models: ['gemini-pro', 'gemini-pro-vision'],
      requiresApiKey: true,
    ),
    AIModelConfig(
      id: 'copilot',
      name: 'Copilot',
      provider: 'Microsoft',
      description: 'AI assistant powered by GPT-4 with web search',
      logoPath: 'assets/images/logos/microsoft.png',
      color: 0xFF0078D4,
      capabilities: [
        'Web Search',
        'Real-time Data',
        'Code Assistance',
        'Research',
      ],
      models: ['bing-chat'],
      requiresApiKey: false,
      supportsWebView: true,
    ),
    AIModelConfig(
      id: 'perplexity',
      name: 'Perplexity',
      provider: 'Perplexity AI',
      description: 'Research-focused AI with real-time web access',
      logoPath: 'assets/images/logos/perplexity.png',
      color: 0xFF6366F1,
      capabilities: [
        'Real-time Search',
        'Citations',
        'Research',
        'Fact Checking',
      ],
      models: ['pplx-7b-online', 'pplx-70b-online'],
      requiresApiKey: true,
    ),
    AIModelConfig(
      id: 'mistral',
      name: 'Mistral AI',
      provider: 'Mistral',
      description: 'Open-source AI models with strong performance',
      logoPath: 'assets/images/logos/mistral.png',
      color: 0xFFFF6B35,
      capabilities: [
        'Multilingual',
        'Code Generation',
        'Reasoning',
        'Open Source',
      ],
      models: ['mistral-large', 'mistral-medium', 'mistral-small'],
      requiresApiKey: true,
    ),
  ];

  // Storage Keys
  static const String apiKeysStorageKey = 'api_keys';
  static const String conversationsStorageKey = 'conversations';
  static const String settingsStorageKey = 'app_settings';
  static const String themeStorageKey = 'theme_mode';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Network Constants
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const Duration streamTimeout = Duration(seconds: 120);
  static const int maxRetryAttempts = 3;
}

class AIModelConfig {
  final String id;
  final String name;
  final String provider;
  final String description;
  final String logoPath;
  final int color;
  final List<String> capabilities;
  final List<String> models;
  final bool requiresApiKey;
  final bool supportsWebView;

  const AIModelConfig({
    required this.id,
    required this.name,
    required this.provider,
    required this.description,
    required this.logoPath,
    required this.color,
    required this.capabilities,
    required this.models,
    required this.requiresApiKey,
    this.supportsWebView = false,
  });
}
