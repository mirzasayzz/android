# 🎯 Getting Started with AppleAI Pro Flutter

This guide will help you transfer your Swift macOS app to this cross-platform Flutter version.

## 📦 Step 1: Transfer Assets from Your Swift App

### Locate Your Swift App Assets

Your Swift app is located at:
```
/Users/mdazharuddin/Desktop/AppleAI Pro update
```

### Find and Copy AI Model Logos

1. **Locate Logo Files** in your Swift project:
   - Look in `Assets.xcassets/` folder
   - Check `Resources/` or `Images/` folders
   - Find logos for: OpenAI, Anthropic, Google, Microsoft, Perplexity, Mistral

2. **Export Logos**:
   - Right-click each logo asset in Xcode
   - Select "Show in Finder"
   - Export as PNG (recommended: 512x512 or 1024x1024)

3. **Copy to Flutter Project**:
   ```bash
   # From your local machine (not in this codespace)
   cp "/Users/mdazharuddin/Desktop/AppleAI Pro update/Assets.xcassets/openai_logo" \
      "/path/to/this/project/assets/images/logos/openai.png"
   ```

### Required Logo Files

Copy these logos from your Swift app:
- `openai.png` - OpenAI/ChatGPT logo
- `anthropic.png` - Anthropic/Claude logo
- `google.png` - Google/Gemini logo
- `microsoft.png` - Microsoft/Copilot logo
- `perplexity.png` - Perplexity AI logo
- `mistral.png` - Mistral AI logo
- `cohere.png` - Cohere logo (if you have it)
- `huggingface.png` - Hugging Face logo (if you have it)

### App Icons and Splash

Also copy:
- App logo/icon → `assets/images/splash/app_logo.png`
- Any custom icons → `assets/images/icons/`

## 🔤 Step 2: Add Fonts

Download Inter font family (free from Google Fonts):
1. Visit: https://fonts.google.com/specimen/Inter
2. Download font files
3. Copy to `assets/fonts/`:
   - `Inter-Regular.ttf` (400)
   - `Inter-Medium.ttf` (500)
   - `Inter-SemiBold.ttf` (600)
   - `Inter-Bold.ttf` (700)

Or use system fonts by commenting out the font configuration in `pubspec.yaml`.

## 🎨 Step 3: Optional - Animations

### Lottie Animations (Optional but Recommended)

1. Visit [LottieFiles](https://lottiefiles.com/)
2. Download free animations for:
   - `typing.json` - Typing indicator
   - `loading.json` - Loading spinner
   - `thinking.json` - AI thinking animation

3. Place in `assets/animations/`

## 📝 Step 4: Add Placeholder Assets (If Needed)

If you don't have the original assets immediately available:

### Create Placeholder Logos

```bash
# Download free AI logos from official sources
wget https://example.com/openai-logo.png -O assets/images/logos/openai.png
wget https://example.com/anthropic-logo.png -O assets/images/logos/anthropic.png
# ... etc
```

Or use text placeholders temporarily until you can copy the real ones.

## 🔧 Step 5: Install Dependencies

```bash
# Make sure you're in the project directory
cd /home/codespace/flutter

# Install Flutter packages
flutter pub get
```

## 🗄️ Step 6: Understand Your Swift App Structure

### Review Your Swift Code

To properly migrate features, review your Swift app's:

1. **API Integration**:
   - Look for files containing API calls
   - Note which AI APIs you're using
   - Find any custom headers or authentication

2. **Features**:
   - What features does your Swift app have?
   - Are there any custom prompts or templates?
   - Do you save conversations locally?

3. **UI Components**:
   - Take screenshots of your Swift app
   - Note color schemes and branding
   - Identify unique UI patterns

### Key Swift Files to Look For

```
YourSwiftApp/
├── Models/              # Data structures
├── Views/               # UI components
├── ViewModels/          # Business logic
├── Services/            # API services
├── Managers/            # App managers
└── Resources/           # Assets
```

## ⚙️ Step 7: Configure API Keys

1. **Find Your Existing API Keys**:
   - Check your Swift app's configuration files
   - Look in Keychain Access (macOS)
   - Check environment variables

2. **Add to Flutter App**:
   - Launch the app: `flutter run -d chrome`
   - Navigate to Settings → API Keys
   - Enter your keys for each service

## 🎯 Step 8: Customize Based on Your Swift App

### Update Branding

Edit `lib/core/constants/app_constants.dart`:
```dart
static const String appName = 'Your App Name';
static const String appDescription = 'Your Description';
```

### Adjust Color Scheme

Edit `lib/core/theme/colors.dart` to match your Swift app's colors:
```dart
static const Color primary = Color(0xYOUR_COLOR);
```

### Add Custom Features

Review `IMPLEMENTATION_PLAN.md` and add features from your Swift app:
- Custom prompts
- Saved templates
- Shortcuts
- Special AI model configurations

## 🚀 Step 9: Run the App

### For Development (Web - Easiest)
```bash
flutter run -d chrome
```

### For macOS (If you move to Mac)
```bash
flutter run -d macos
```

### For Linux Desktop
```bash
flutter run -d linux
```

## 📋 Step 10: Migration Checklist

Use this checklist to track your migration:

### Assets
- [ ] OpenAI logo copied
- [ ] Anthropic logo copied
- [ ] Google logo copied
- [ ] Microsoft logo copied
- [ ] Perplexity logo copied
- [ ] Mistral logo copied
- [ ] App icon copied
- [ ] Inter fonts installed
- [ ] Animations added (optional)

### Configuration
- [ ] API keys configured
- [ ] App name updated
- [ ] Colors matched to Swift app
- [ ] Theme preferences set

### Features to Migrate
- [ ] List all features from Swift app
- [ ] Prioritize features
- [ ] Plan implementation for each
- [ ] Test on target platforms

## 🎨 Step 11: Recreate Your UI

### Take Screenshots of Swift App

1. Main dashboard
2. Chat interface
3. Settings screens
4. Any custom dialogs or modals

### Match the Design

Use the Flutter components in:
- `lib/screens/` - for main screens
- `lib/widgets/` - for reusable components

Refer to the premium UI/UX section in `IMPLEMENTATION_PLAN.md` for design guidelines.

## 🔑 Step 12: Transfer API Integration Logic

### From Swift to Flutter

Your Swift API calls:
```swift
// Swift
URLSession.shared.dataTask(with: request) { data, response, error in
    // Handle response
}
```

Becomes Flutter:
```dart
// Flutter (using Dio)
final response = await _dio.post(
  endpoint,
  data: requestData,
);
```

Review your Swift networking code and adapt it to the service classes in `lib/services/ai_services/`.

## 📱 Platform-Specific Notes

### If Running on Your Mac Later

When you clone this to your Mac:
```bash
# Enable macOS platform
flutter create --platforms=macos .

# Run on macOS
flutter run -d macos
```

### Desktop Features

The Flutter version includes features that may not be in your Swift app:
- Cross-platform support (Windows, Linux)
- Web deployment option
- Mobile support (iOS, Android)

## 🆘 Troubleshooting

### Assets Not Loading

Check:
1. Assets are in correct folders
2. `pubspec.yaml` includes asset paths
3. Run `flutter clean` and `flutter pub get`

### API Errors

- Verify API keys are correct
- Check network connectivity
- Review API endpoint configurations in `lib/core/constants/api_endpoints.dart`

### Font Issues

- Ensure font files are in `assets/fonts/`
- Verify `pubspec.yaml` font configuration
- Restart the app after adding fonts

## 📞 Next Steps

1. ✅ Complete the asset transfer
2. ✅ Run the app for the first time
3. ✅ Add your API keys
4. ✅ Test each AI model
5. 🔄 Implement any missing features from your Swift app
6. 🎨 Customize the UI to match your brand
7. 🚀 Deploy to your preferred platforms

## 💡 Pro Tips

1. **Keep Your Swift App**: Don't delete it until the Flutter version has feature parity
2. **Test Incrementally**: Test each AI model as you add its API key
3. **Backup API Keys**: Store them securely (use a password manager)
4. **Use Version Control**: Commit changes frequently
5. **Documentation**: Document any custom features you add

---

**You're all set!** The foundation is complete. Now it's time to add your assets and start using your cross-platform AI aggregator! 🎉
