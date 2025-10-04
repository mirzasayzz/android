class ApiEndpoints {
  // OpenAI
  static const String openAIBaseUrl = 'https://api.openai.com/v1';
  static const String openAIChatCompletions = '/chat/completions';
  static const String openAIModels = '/models';
  static const String openAIImageGenerations = '/images/generations';

  // Anthropic Claude
  static const String claudeBaseUrl = 'https://api.anthropic.com/v1';
  static const String claudeMessages = '/messages';
  static const String claudeVersion = '2023-06-01';

  // Google Gemini
  static const String geminiBaseUrl = 'https://generativelanguage.googleapis.com/v1beta';
  static const String geminiGenerateContent = '/models/{model}:generateContent';
  static const String geminiStreamGenerateContent = '/models/{model}:streamGenerateContent';

  // Perplexity AI
  static const String perplexityBaseUrl = 'https://api.perplexity.ai';
  static const String perplexityChatCompletions = '/chat/completions';

  // Mistral AI
  static const String mistralBaseUrl = 'https://api.mistral.ai/v1';
  static const String mistralChatCompletions = '/chat/completions';
  static const String mistralModels = '/models';

  // Cohere
  static const String cohereBaseUrl = 'https://api.cohere.ai/v1';
  static const String cohereGenerate = '/generate';
  static const String cohereChat = '/chat';

  // Hugging Face
  static const String huggingFaceBaseUrl = 'https://api-inference.huggingface.co';
  static const String huggingFaceModels = '/models';

  // WebView URLs for models that support web interface
  static const String copilotWebUrl = 'https://copilot.microsoft.com/';
  static const String bingChatUrl = 'https://www.bing.com/chat';
  static const String chatGptWebUrl = 'https://chat.openai.com/';
  static const String claudeWebUrl = 'https://claude.ai/';
  static const String geminiWebUrl = 'https://gemini.google.com/';

  // Headers
  static Map<String, String> getOpenAIHeaders(String apiKey) => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  static Map<String, String> getClaudeHeaders(String apiKey) => {
        'x-api-key': apiKey,
        'anthropic-version': claudeVersion,
        'Content-Type': 'application/json',
      };

  static Map<String, String> getGeminiHeaders(String apiKey) => {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      };

  static Map<String, String> getPerplexityHeaders(String apiKey) => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  static Map<String, String> getMistralHeaders(String apiKey) => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  static Map<String, String> getCohereHeaders(String apiKey) => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };
}
