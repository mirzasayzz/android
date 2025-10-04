import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';
import 'motion.dart';
import 'text_styles.dart';

class AppTheme {
  static ThemeData _baseTheme({required bool isDark}) {
    final colorScheme = isDark
        ? const ColorScheme.dark(
            primary: AppColors.primaryLight,
            onPrimary: AppColors.darkBackground,
            primaryContainer: AppColors.primaryDark,
            onPrimaryContainer: AppColors.primaryLight,
            secondary: AppColors.secondaryLight,
            onSecondary: AppColors.darkBackground,
            secondaryContainer: AppColors.secondaryDark,
            onSecondaryContainer: AppColors.secondaryLight,
            tertiary: AppColors.accentLight,
            onTertiary: AppColors.darkBackground,
            error: AppColors.error,
            onError: AppColors.darkBackground,
            errorContainer: AppColors.errorDark,
            onErrorContainer: AppColors.errorLight,
            surface: AppColors.darkSurface,
            onSurface: AppColors.darkOnSurface,
            surfaceVariant: AppColors.darkSurfaceVariant,
            onSurfaceVariant: AppColors.darkOnSurfaceVariant,
            outline: AppColors.darkDivider,
            background: AppColors.darkBackground,
            onBackground: AppColors.darkOnBackground,
          )
        : const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            primaryContainer: AppColors.primaryLight,
            onPrimaryContainer: AppColors.primaryDark,
            secondary: AppColors.secondary,
            onSecondary: Colors.white,
            secondaryContainer: AppColors.secondaryLight,
            onSecondaryContainer: AppColors.secondaryDark,
            tertiary: AppColors.accent,
            onTertiary: Colors.white,
            error: AppColors.error,
            onError: Colors.white,
            errorContainer: AppColors.errorLight,
            onErrorContainer: AppColors.errorDark,
            surface: AppColors.lightSurface,
            onSurface: AppColors.lightOnSurface,
            surfaceVariant: AppColors.lightSurfaceVariant,
            onSurfaceVariant: AppColors.lightOnSurfaceVariant,
            outline: AppColors.lightDivider,
            background: AppColors.lightBackground,
            onBackground: AppColors.lightOnBackground,
          );

    final brightness = isDark ? Brightness.dark : Brightness.light;
    final motionTokens = isDark ? const MotionTokens.dark() : const MotionTokens.light();

    final textTheme = isDark
        ? TextTheme(
            displayLarge: AppTextStyles.displayLarge.copyWith(color: AppColors.darkOnSurface),
            displayMedium: AppTextStyles.displayMedium.copyWith(color: AppColors.darkOnSurface),
            displaySmall: AppTextStyles.displaySmall.copyWith(color: AppColors.darkOnSurface),
            headlineLarge: AppTextStyles.headlineLarge.copyWith(color: AppColors.darkOnSurface),
            headlineMedium: AppTextStyles.headlineMedium.copyWith(color: AppColors.darkOnSurface),
            headlineSmall: AppTextStyles.headlineSmall.copyWith(color: AppColors.darkOnSurface),
            titleLarge: AppTextStyles.titleLarge.copyWith(color: AppColors.darkOnSurface),
            titleMedium: AppTextStyles.titleMedium.copyWith(color: AppColors.darkOnSurface),
            titleSmall: AppTextStyles.titleSmall.copyWith(color: AppColors.darkOnSurface),
            labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.darkOnSurface),
            labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.darkOnSurface),
            labelSmall: AppTextStyles.labelSmall.copyWith(color: AppColors.darkOnSurface),
            bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.darkOnSurface),
            bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.darkOnSurface),
            bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.darkOnSurface),
          )
        : const TextTheme(
            displayLarge: AppTextStyles.displayLarge,
            displayMedium: AppTextStyles.displayMedium,
            displaySmall: AppTextStyles.displaySmall,
            headlineLarge: AppTextStyles.headlineLarge,
            headlineMedium: AppTextStyles.headlineMedium,
            headlineSmall: AppTextStyles.headlineSmall,
            titleLarge: AppTextStyles.titleLarge,
            titleMedium: AppTextStyles.titleMedium,
            titleSmall: AppTextStyles.titleSmall,
            labelLarge: AppTextStyles.labelLarge,
            labelMedium: AppTextStyles.labelMedium,
            labelSmall: AppTextStyles.labelSmall,
            bodyLarge: AppTextStyles.bodyLarge,
            bodyMedium: AppTextStyles.bodyMedium,
            bodySmall: AppTextStyles.bodySmall,
          );

    final scaffoldBackground = isDark ? AppColors.darkBackground : AppColors.lightBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: scaffoldBackground,
      colorScheme: colorScheme,
      extensions: <ThemeExtension<dynamic>>[
        motionTokens,
      ],
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        foregroundColor: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: AppTextStyles.titleLarge.copyWith(
          color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        ),
        systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        indicatorColor: isDark ? AppColors.primaryDark : AppColors.primaryLight,
        elevation: 0,
        iconTheme: MaterialStateProperty.resolveWith((states) {
          final color = states.contains(MaterialState.selected)
              ? (isDark ? AppColors.primaryLight : AppColors.primary)
              : (isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant);
          return IconThemeData(color: color);
        }),
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          final color = states.contains(MaterialState.selected)
              ? (isDark ? AppColors.primaryLight : AppColors.primary)
              : (isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant);
          return AppTextStyles.labelMedium.copyWith(color: color);
        }),
      ),
      cardTheme: CardTheme(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        elevation: 6,
        shadowColor: isDark ? AppColors.darkShadow : AppColors.lightShadow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? AppColors.primaryLight : AppColors.primary,
          foregroundColor: isDark ? AppColors.darkBackground : Colors.white,
          elevation: 6,
          shadowColor: isDark ? AppColors.darkShadow : AppColors.lightShadow,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: AppTextStyles.buttonLarge,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: isDark ? AppColors.primaryLight : AppColors.primary,
          textStyle: AppTextStyles.buttonMedium,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? AppColors.primaryLight : AppColors.primary,
          side: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: AppTextStyles.buttonMedium,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: isDark ? AppColors.secondaryLight : AppColors.secondary,
          foregroundColor: isDark ? AppColors.darkBackground : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: AppTextStyles.buttonMedium,
        ),
      ),
      iconTheme: IconThemeData(
        color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        size: 20,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: isDark ? AppColors.primaryLight : AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        fillColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        labelStyle: AppTextStyles.labelSmall.copyWith(
          color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        deleteIconColor: isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: AppTextStyles.titleLarge.copyWith(
          color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        ),
        contentTextStyle: AppTextStyles.bodyMedium.copyWith(
          color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant,
        ),
        elevation: 12,
      ),
      dividerTheme: DividerThemeData(
        color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        space: 0,
        thickness: 1,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant,
        textColor: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        tileColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        contentTextStyle: AppTextStyles.bodyMedium.copyWith(
          color: isDark ? AppColors.darkOnSurface : AppColors.lightOnSurface,
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      scrollbarTheme: ScrollbarThemeData(
        radius: const Radius.circular(12),
        thickness: MaterialStateProperty.all(8),
        thumbColor: MaterialStateProperty.all(
          (isDark ? AppColors.darkOnSurfaceVariant : AppColors.lightOnSurfaceVariant).withOpacity(0.6),
        ),
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: const FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: const CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: const ZoomPageTransitionsBuilder(),
          TargetPlatform.windows: const FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: const FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: const FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ThemeData get lightTheme => _baseTheme(isDark: false);
  static ThemeData get darkTheme => _baseTheme(isDark: true);
}
