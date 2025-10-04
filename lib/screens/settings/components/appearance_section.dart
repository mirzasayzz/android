import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/breakpoints.dart';
import '../../../core/utils/extensions.dart';
import '../../../providers/settings_provider.dart';

class AppearanceSection extends ConsumerWidget {
  const AppearanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return settings.when(
      data: (settings) => ListView(
        padding: context.responsivePadding,
        children: [
          // Header
          Text(
            'Appearance',
            style: context.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Customize the look and feel of the app.',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),

          // Theme Mode
          Text(
            'Theme',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('Light'),
                  subtitle: const Text('Always use light theme'),
                  value: ThemeMode.light,
                  groupValue: settings.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(settingsProvider.notifier).updateThemeMode(value);
                    }
                  },
                ),
                const Divider(height: 1),
                RadioListTile<ThemeMode>(
                  title: const Text('Dark'),
                  subtitle: const Text('Always use dark theme'),
                  value: ThemeMode.dark,
                  groupValue: settings.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(settingsProvider.notifier).updateThemeMode(value);
                    }
                  },
                ),
                const Divider(height: 1),
                RadioListTile<ThemeMode>(
                  title: const Text('System'),
                  subtitle: const Text('Follow system settings'),
                  value: ThemeMode.system,
                  groupValue: settings.themeMode,
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(settingsProvider.notifier).updateThemeMode(value);
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Animations
          Text(
            'Motion',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Enable animations'),
              subtitle: const Text('Smooth transitions and effects'),
              value: settings.enableAnimations,
              onChanged: (value) {
                ref.read(settingsProvider.notifier).updateAnimations(value);
              },
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Haptic feedback'),
              subtitle: const Text('Vibration feedback for interactions'),
              value: settings.enableHapticFeedback,
              onChanged: (value) {
                ref.read(settingsProvider.notifier).updateHapticFeedback(value);
              },
            ),
          ),
          const SizedBox(height: 32),

          // UI Preferences
          Text(
            'Interface',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Font size'),
                  subtitle: Text('${settings.uiPreferences.fontSize.toInt()}pt'),
                  trailing: SizedBox(
                    width: 200,
                    child: Slider(
                      value: settings.uiPreferences.fontSize,
                      min: 12,
                      max: 20,
                      divisions: 8,
                      label: '${settings.uiPreferences.fontSize.toInt()}pt',
                      onChanged: (value) {
                        final newPrefs = settings.uiPreferences.copyWith(
                          fontSize: value,
                        );
                        ref.read(settingsProvider.notifier).updateSettings(
                              settings.copyWith(uiPreferences: newPrefs),
                            );
                      },
                    ),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Compact mode'),
                  subtitle: const Text('Reduce spacing and padding'),
                  value: settings.uiPreferences.compactMode,
                  onChanged: (value) {
                    final newPrefs = settings.uiPreferences.copyWith(
                      compactMode: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(uiPreferences: newPrefs),
                        );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Show timestamps'),
                  subtitle: const Text('Display message timestamps'),
                  value: settings.uiPreferences.showTimestamps,
                  onChanged: (value) {
                    final newPrefs = settings.uiPreferences.copyWith(
                      showTimestamps: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(uiPreferences: newPrefs),
                        );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Show token count'),
                  subtitle: const Text('Display token usage in messages'),
                  value: settings.uiPreferences.showTokenCount,
                  onChanged: (value) {
                    final newPrefs = settings.uiPreferences.copyWith(
                      showTokenCount: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(uiPreferences: newPrefs),
                        );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error loading settings: $error'),
      ),
    );
  }
}
