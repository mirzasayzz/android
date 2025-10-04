import 'package:flutter/material.dart';

class AppColors {
  // Brand Core
  static const Color primary = Color(0xFF6366F1); // Indigo Aurora
  static const Color primaryLight = Color(0xFF8B5CF6);
  static const Color primaryDark = Color(0xFF4338CA);

  static const Color secondary = Color(0xFF10B981); // Emerald Pulse
  static const Color secondaryLight = Color(0xFF34D399);
  static const Color secondaryDark = Color(0xFF047857);

  static const Color accent = Color(0xFFF59E0B); // Solar Amber
  static const Color accentLight = Color(0xFFFBBF24);
  static const Color accentDark = Color(0xFFD97706);

  // Neutral Palette – Light Theme
  static const Color lightBackground = Color(0xFFF8FAFF); // Soft mist
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1F5F9);
  static const Color lightOnBackground = Color(0xFF0F172A);
  static const Color lightOnSurface = Color(0xFF111827);
  static const Color lightOnSurfaceVariant = Color(0xFF6B7280);
  static const Color lightGlass = Color(0xCCFFFFFF);
  static const Color lightDivider = Color(0xFFE2E8F0);

  // Neutral Palette – Dark Theme
  static const Color darkBackground = Color(0xFF0F0F0F); // Obsidian
  static const Color darkSurface = Color(0xFF16181D);
  static const Color darkSurfaceVariant = Color(0xFF1F2128);
  static const Color darkOnBackground = Color(0xFFECEFF9);
  static const Color darkOnSurface = Color(0xFFE5E7F4);
  static const Color darkOnSurfaceVariant = Color(0xFF9CA3AF);
  static const Color darkGlass = Color(0x80181921);
  static const Color darkDivider = Color(0xFF2C2F37);

  // Elevated tones
  static const Color glassStroke = Color(0x33FFFFFF);
  static const Color glassHighlight = Color(0x1AFFFFFF);
  static const Color glassShadow = Color(0x1A0F172A);

  // Semantic Colors
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFFBBF7D0);
  static const Color successDark = Color(0xFF047857);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFDE68A);
  static const Color warningDark = Color(0xFFB45309);

  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFECACA);
  static const Color errorDark = Color(0xFFDC2626);

  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFBFDBFE);
  static const Color infoDark = Color(0xFF1D4ED8);

  // Surfaces & Overlays
  static const Color overlayLight = Color(0x80FFFFFF);
  static const Color overlayDark = Color(0x80141824);
  static const Color scrim = Color(0xCC0F172A);

  // AI Model Brand Colors
  static const Color openAI = Color(0xFF10A37F);
  static const Color anthropic = Color(0xFFD97706);
  static const Color google = Color(0xFF4285F4);
  static const Color microsoft = Color(0xFF0078D4);
  static const Color perplexity = Color(0xFF6366F1);
  static const Color mistral = Color(0xFFFF6B35);
  static const Color cohere = Color(0xFF39C5BB);
  static const Color huggingFace = Color(0xFFFFD21E);

  // Chat Bubble Colors
  static const Color userMessageBubble = primary;
  static const Color assistantMessageBubble = lightSurfaceVariant;
  static const Color userMessageBubbleDark = primaryDark;
  static const Color assistantMessageBubbleDark = darkSurfaceVariant;

  // Border & Shadow Colors
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color darkBorder = Color(0xFF30323A);
  static const Color lightShadow = Color(0x1A0F172A);
  static const Color darkShadow = Color(0x33000000);

  // Gradient Systems
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
    Color(0xFFA855F7),
  ];

  static const List<Color> sunriseGradient = [
    Color(0xFFFFB347),
    Color(0xFFFF6B6B),
  ];

  static const List<Color> auroraGradient = [
    Color(0xFF0EA5E9),
    Color(0xFF38BDF8),
    Color(0xFF818CF8),
  ];

  static const List<Color> emeraldGradient = [
    Color(0xFF10B981),
    Color(0xFF22D3EE),
  ];

  // Utility
  static Color getModelColor(String modelId) {
    switch (modelId.toLowerCase()) {
      case 'chatgpt':
      case 'openai':
        return openAI;
      case 'claude':
      case 'anthropic':
        return anthropic;
      case 'gemini':
      case 'google':
        return google;
      case 'copilot':
      case 'microsoft':
        return microsoft;
      case 'perplexity':
        return perplexity;
      case 'mistral':
        return mistral;
      case 'cohere':
        return cohere;
      case 'huggingface':
        return huggingFace;
      default:
        return primary;
    }
  }
}
