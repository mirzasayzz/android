class AssetPaths {
  // AI Model Logos
  static const String openAILogo = 'assets/images/logos/openai.png';
  static const String anthropicLogo = 'assets/images/logos/anthropic.png';
  static const String googleLogo = 'assets/images/logos/google.png';
  static const String microsoftLogo = 'assets/images/logos/microsoft.png';
  static const String perplexityLogo = 'assets/images/logos/perplexity.png';
  static const String mistralLogo = 'assets/images/logos/mistral.png';
  static const String cohereLogo = 'assets/images/logos/cohere.png';
  static const String huggingFaceLogo = 'assets/images/logos/huggingface.png';

  // App Icons
  static const String chatIcon = 'assets/images/icons/chat.png';
  static const String settingsIcon = 'assets/images/icons/settings.png';
  static const String searchIcon = 'assets/images/icons/search.png';
  static const String menuIcon = 'assets/images/icons/menu.png';
  static const String sendIcon = 'assets/images/icons/send.png';
  static const String attachIcon = 'assets/images/icons/attach.png';
  static const String exportIcon = 'assets/images/icons/export.png';
  static const String importIcon = 'assets/images/icons/import.png';
  static const String copyIcon = 'assets/images/icons/copy.png';
  static const String shareIcon = 'assets/images/icons/share.png';

  // Splash and Branding
  static const String appLogo = 'assets/images/splash/app_logo.png';
  static const String splashBackground = 'assets/images/splash/background.png';

  // Animations
  static const String typingAnimation = 'assets/animations/typing.json';
  static const String loadingAnimation = 'assets/animations/loading.json';
  static const String thinkingAnimation = 'assets/animations/thinking.json';
  static const String successAnimation = 'assets/animations/success.json';
  static const String errorAnimation = 'assets/animations/error.json';

  // Data Files
  static const String promptTemplates = 'assets/data/prompt_templates.json';
  static const String aiModelCapabilities = 'assets/data/model_capabilities.json';
  static const String defaultSettings = 'assets/data/default_settings.json';

  // Get logo path by AI model ID
  static String getLogoPath(String modelId) {
    switch (modelId.toLowerCase()) {
      case 'chatgpt':
      case 'openai':
        return openAILogo;
      case 'claude':
      case 'anthropic':
        return anthropicLogo;
      case 'gemini':
      case 'google':
        return googleLogo;
      case 'copilot':
      case 'microsoft':
        return microsoftLogo;
      case 'perplexity':
        return perplexityLogo;
      case 'mistral':
        return mistralLogo;
      case 'cohere':
        return cohereLogo;
      case 'huggingface':
        return huggingFaceLogo;
      default:
        return appLogo;
    }
  }

  // Get animation path by type
  static String getAnimationPath(String type) {
    switch (type.toLowerCase()) {
      case 'typing':
        return typingAnimation;
      case 'loading':
        return loadingAnimation;
      case 'thinking':
        return thinkingAnimation;
      case 'success':
        return successAnimation;
      case 'error':
        return errorAnimation;
      default:
        return loadingAnimation;
    }
  }
}
