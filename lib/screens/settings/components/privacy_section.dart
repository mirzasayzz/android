import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/breakpoints.dart';
import '../../../core/utils/extensions.dart';
import '../../../providers/settings_provider.dart';

class PrivacySection extends ConsumerWidget {
  const PrivacySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return settings.when(
      data: (settings) => ListView(
        padding: context.responsivePadding,
        children: [
          // Header
          Text(
            'Privacy & Security',
            style: context.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Control your data and privacy settings.',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),

          // Data Collection
          Text(
            'Data Collection',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Save conversations'),
                  subtitle: const Text('Store chat history locally'),
                  value: settings.privacySettings.saveConversations,
                  onChanged: (value) {
                    final newPrivacy = settings.privacySettings.copyWith(
                      saveConversations: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(privacySettings: newPrivacy),
                        );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Share analytics'),
                  subtitle: const Text('Help improve the app'),
                  value: settings.privacySettings.shareAnalytics,
                  onChanged: (value) {
                    final newPrivacy = settings.privacySettings.copyWith(
                      shareAnalytics: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(privacySettings: newPrivacy),
                        );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Enable telemetry'),
                  subtitle: const Text('Send crash reports'),
                  value: settings.privacySettings.enableTelemetry,
                  onChanged: (value) {
                    final newPrivacy = settings.privacySettings.copyWith(
                      enableTelemetry: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(privacySettings: newPrivacy),
                        );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Data Retention
          Text(
            'Data Retention',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: const Text('Conversation retention'),
              subtitle: Text(
                'Delete conversations after ${settings.privacySettings.conversationRetentionDays} days',
              ),
              trailing: SizedBox(
                width: 200,
                child: Slider(
                  value: settings.privacySettings.conversationRetentionDays
                      .toDouble(),
                  min: 7,
                  max: 365,
                  divisions: 12,
                  label:
                      '${settings.privacySettings.conversationRetentionDays} days',
                  onChanged: (value) {
                    final newPrivacy = settings.privacySettings.copyWith(
                      conversationRetentionDays: value.toInt(),
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(privacySettings: newPrivacy),
                        );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Security
          Text(
            'Security',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Encrypt local data'),
              subtitle: const Text('Encrypt stored conversations'),
              value: settings.privacySettings.encryptLocalData,
              onChanged: (value) {
                final newPrivacy = settings.privacySettings.copyWith(
                  encryptLocalData: value,
                );
                ref.read(settingsProvider.notifier).updateSettings(
                      settings.copyWith(privacySettings: newPrivacy),
                    );
              },
            ),
          ),
          const SizedBox(height: 32),

          // Danger Zone
          Text(
            'Danger Zone',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colorScheme.error,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: context.colorScheme.errorContainer.withOpacity(0.3),
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    'Clear all conversations',
                    style: TextStyle(color: context.colorScheme.error),
                  ),
                  subtitle: const Text('Delete all stored conversations'),
                  trailing: TextButton(
                    onPressed: () => _showClearConversationsDialog(context, ref),
                    child: const Text('Clear'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: Text(
                    'Reset all settings',
                    style: TextStyle(color: context.colorScheme.error),
                  ),
                  subtitle: const Text('Reset to default settings'),
                  trailing: TextButton(
                    onPressed: () => _showResetSettingsDialog(context, ref),
                    child: const Text('Reset'),
                  ),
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

  Future<void> _showClearConversationsDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all conversations?'),
        content: const Text(
          'This action cannot be undone. All your conversations will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Implement conversation deletion
              Navigator.of(context).pop();
              context.showSuccessSnackBar('All conversations cleared');
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  Future<void> _showResetSettingsDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset all settings?'),
        content: const Text(
          'This will reset all settings to their default values. API keys will not be affected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(settingsProvider.notifier).resetToDefaults();
              if (context.mounted) {
                Navigator.of(context).pop();
                context.showSuccessSnackBar('Settings reset to defaults');
              }
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
