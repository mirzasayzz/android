# 🚀 AppleAI Pro - Flutter Edition

> A premium cross-platform AI aggregator that brings multiple AI assistants into one beautiful, unified experience.

![Flutter](https://img.shields.io/badge/Flutter-3.24.5-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.5.4-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-Private-red)

## ✨ Features

### 🤖 Supported AI Models
- **ChatGPT** (OpenAI) - GPT-4, GPT-3.5-turbo
- **Claude** (Anthropic) - Claude-3.5-sonnet, Claude-3-haiku, Claude-3-opus
- **Gemini** (Google) - Gemini Pro, Gemini Pro Vision
- **Copilot** (Microsoft) - Bing Chat with web search
- **Perplexity AI** - Research-focused with citations
- **Mistral AI** - Open-source models
- **Coming Soon**: Cohere, Hugging Face, Local models (Ollama)

### 💎 Key Capabilities
- ⚡ **Real-time Streaming** - See AI responses as they're generated
- 🎨 **Beautiful UI** - Glassmorphic design with smooth animations
- 🌓 **Dark/Light Themes** - Adaptive themes that follow system preferences
- 📱 **Cross-Platform** - Works on Web, Desktop (Linux, macOS, Windows), and Mobile
- 💬 **Conversation Management** - Save, search, and organize your chats
- 📎 **File Attachments** - Upload documents and images
- 🔐 **Secure API Keys** - Local storage of your API credentials
- 🎯 **Model Comparison** - Compare responses from different AI models
- 📊 **Usage Tracking** - Monitor tokens and costs
- 🎭 **Custom Prompts** - Save and reuse your favorite prompts

## 📸 Screenshots

### Dashboard
Beautiful grid of AI models with their capabilities and status indicators.

### Chat Interface
Clean, modern chat interface with markdown support, code highlighting, and smooth animations.

### Settings
Comprehensive settings with API key management, themes, and preferences.

## 🛠️ Tech Stack

- **Framework**: Flutter 3.24.5
- **State Management**: Riverpod
- **HTTP Client**: Dio
- **Local Storage**: Hive + SharedPreferences
- **Navigation**: GoRouter
- **UI Components**: Material 3 with custom theming
- **WebView**: webview_flutter (for web-based AI services)
- **Animations**: Lottie, Custom animations

## 📋 Prerequisites

- Flutter SDK 3.24.5 or later
- Dart SDK 3.5.4 or later
- **API Keys** for the AI services you want to use:
  - [OpenAI API Key](https://platform.openai.com/api-keys)
  - [Anthropic API Key](https://console.anthropic.com/)
  - [Google AI Studio API Key](https://makersuite.google.com/app/apikey)
  - [Perplexity API Key](https://www.perplexity.ai/settings/api)
  - [Mistral API Key](https://console.mistral.ai/)

## 🚀 Getting Started

### 1. Install Dependencies

```bash
# Install Flutter dependencies
flutter pub get

# Generate code (if needed)
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Add Your Assets

Place your AI model logos and icons in the appropriate directories:

```
assets/
├── images/
│   ├── logos/          # AI provider logos
│   │   ├── openai.png
│   │   ├── anthropic.png
│   │   ├── google.png
│   │   ├── microsoft.png
│   │   ├── perplexity.png
│   │   └── mistral.png
│   ├── icons/          # App icons
│   └── splash/         # Splash screen assets
├── animations/         # Lottie animations
└── fonts/             # Inter font family
    ├── Inter-Regular.ttf
    ├── Inter-Medium.ttf
    ├── Inter-SemiBold.ttf
    └── Inter-Bold.ttf
```

**Note**: You can download placeholder logos from the respective AI provider websites or use the ones from your Swift app.

### 3. Configure API Keys

Launch the app and go to Settings → API Keys to add your keys for each AI service.

### 4. Run the App

```bash
# Run on Chrome (recommended for development)
flutter run -d chrome

# Run on Linux desktop
flutter run -d linux

# Run on your device
flutter run
```

## 📱 Platform-Specific Setup

### Web
```bash
flutter build web
flutter run -d chrome --web-port 8080
```

### Linux Desktop
```bash
flutter build linux
flutter run -d linux
```

### macOS (requires macOS machine)
```bash
flutter build macos
```

### Windows (requires Windows machine)
```bash
flutter build windows
```

### Android/iOS
```bash
flutter build apk  # Android
flutter build ios  # iOS
```

## 📂 Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants, API endpoints, asset paths
│   ├── theme/             # Theme configuration, colors, text styles
│   ├── utils/             # Helper functions and extensions
│   └── router/            # Navigation configuration
├── models/                # Data models
│   ├── ai_model.dart
│   ├── chat_message.dart
│   ├── conversation.dart
│   └── user_settings.dart
├── services/              # Business logic
│   ├── ai_services/       # AI API integrations
│   ├── storage/           # Local data persistence
│   ├── network/           # HTTP client setup
│   └── platform/          # Platform-specific services
├── providers/             # Riverpod state providers
├── screens/               # UI screens
│   ├── home/
│   ├── chat/
│   ├── settings/
│   └── onboarding/
├── widgets/               # Reusable UI components
│   ├── common/
│   └── ai_specific/
└── main.dart             # App entry point
```

## 🎨 Customization

### Adding a New AI Model

1. Add model configuration in `lib/core/constants/app_constants.dart`
2. Create service class in `lib/services/ai_services/`
3. Add API endpoints in `lib/core/constants/api_endpoints.dart`
4. Add logo to `assets/images/logos/`
5. Update UI to display the new model

### Modifying Theme

Edit `lib/core/theme/app_theme.dart` to customize colors, typography, and component styles.

### Adding Custom Animations

Place Lottie JSON files in `assets/animations/` and reference them in `lib/core/constants/asset_paths.dart`.

## 🔧 Development

### Code Generation

```bash
# Watch for changes and regenerate code
flutter pub run build_runner watch

# One-time generation
flutter pub run build_runner build --delete-conflicting-outputs
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

### Linting

```bash
# Analyze code
flutter analyze

# Fix formatting
dart format lib/ test/
```

## 📊 Features Roadmap

### ✅ Phase 1 - Core Foundation (Completed)
- [x] Project structure setup
- [x] Theme system implementation
- [x] Data models creation
- [x] Constants and configuration

### 🚧 Phase 2 - AI Integration (In Progress)
- [ ] Base AI service interface
- [ ] OpenAI/ChatGPT integration
- [ ] Claude API integration
- [ ] Gemini API integration
- [ ] Basic chat functionality

### 📅 Phase 3 - UI Implementation
- [ ] Home dashboard with AI model grid
- [ ] Chat interface with streaming
- [ ] Settings screen
- [ ] Conversation history

### 📅 Phase 4 - Advanced Features
- [ ] File uploads
- [ ] Image generation support
- [ ] Model comparison mode
- [ ] Export/Import conversations
- [ ] Prompt library

### 📅 Phase 5 - Polish & Optimization
- [ ] Platform-specific optimizations
- [ ] Performance improvements
- [ ] Comprehensive testing
- [ ] Documentation

## 🐛 Known Issues

- Web platform may have CORS issues with some AI APIs
- Desktop platforms require additional setup for window management
- Mobile platforms not yet fully tested

## 🤝 Contributing

This is a private project. For questions or suggestions, please contact the project owner.

## 📄 License

Private - All rights reserved

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- AI providers: OpenAI, Anthropic, Google, Microsoft, Perplexity, Mistral
- The Flutter community for packages and inspiration

## 📞 Support

For issues or questions:
1. Check the [IMPLEMENTATION_PLAN.md](IMPLEMENTATION_PLAN.md) for detailed architecture
2. Review existing code examples in the project
3. Contact the project maintainer

---

**Built with ❤️ using Flutter**