import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/breakpoints.dart';
import '../../../core/utils/extensions.dart';
import '../../../providers/ai_models_provider.dart';
import '../../../providers/settings_provider.dart';

class GeneralSection extends ConsumerWidget {
  const GeneralSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final aiModels = ref.watch(aiModelsProvider);

    return settings.when(
      data: (settings) => ListView(
        padding: context.responsivePadding,
        children: [
          // Header
          Text(
            'General Settings',
            style: context.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Configure general app behavior and preferences.',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),

          // Default AI Model
          Text(
            'Default AI Model',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: aiModels.map((model) {
                final isSelected = model.id == settings.defaultAIModel;
                return Column(
                  children: [
                    RadioListTile<String>(
                      title: Text(model.name),
                      subtitle: Text(model.provider),
                      value: model.id,
                      groupValue: settings.defaultAIModel,
                      onChanged: (value) {
                        if (value != null) {
                          ref
                              .read(settingsProvider.notifier)
                              .updateDefaultModel(value);
                        }
                      },
                      secondary: CircleAvatar(
                        backgroundColor: model.brandColor.withOpacity(0.1),
                        child: Icon(
                          Icons.auto_awesome,
                          color: model.brandColor,
                          size: 20,
                        ),
                      ),
                    ),
                    if (model != aiModels.last) const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 32),

          // Conversation Defaults
          Text(
            'Conversation Defaults',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Temperature'),
                  subtitle: Text(
                    '${settings.conversationDefaults.temperature.toStringAsFixed(1)} - Controls randomness',
                  ),
                  trailing: SizedBox(
                    width: 200,
                    child: Slider(
                      value: settings.conversationDefaults.temperature,
                      min: 0.0,
                      max: 2.0,
                      divisions: 20,
                      label: settings.conversationDefaults.temperature
                          .toStringAsFixed(1),
                      onChanged: (value) {
                        final newDefaults =
                            settings.conversationDefaults.copyWith(
                          temperature: value,
                        );
                        ref.read(settingsProvider.notifier).updateSettings(
                              settings.copyWith(
                                conversationDefaults: newDefaults,
                              ),
                            );
                      },
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Max tokens'),
                  subtitle: Text(
                    '${settings.conversationDefaults.maxTokens} tokens',
                  ),
                  trailing: SizedBox(
                    width: 200,
                    child: Slider(
                      value: settings.conversationDefaults.maxTokens.toDouble(),
                      min: 512,
                      max: 8192,
                      divisions: 15,
                      label: '${settings.conversationDefaults.maxTokens}',
                      onChanged: (value) {
                        final newDefaults =
                            settings.conversationDefaults.copyWith(
                          maxTokens: value.toInt(),
                        );
                        ref.read(settingsProvider.notifier).updateSettings(
                              settings.copyWith(
                                conversationDefaults: newDefaults,
                              ),
                            );
                      },
                    ),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Enable streaming'),
                  subtitle: const Text('Stream responses in real-time'),
                  value: settings.conversationDefaults.enableStreaming,
                  onChanged: (value) {
                    final newDefaults = settings.conversationDefaults.copyWith(
                      enableStreaming: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(conversationDefaults: newDefaults),
                        );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Save history'),
                  subtitle: const Text('Store conversations locally'),
                  value: settings.conversationDefaults.saveHistory,
                  onChanged: (value) {
                    final newDefaults = settings.conversationDefaults.copyWith(
                      saveHistory: value,
                    );
                    ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(conversationDefaults: newDefaults),
                        );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Notifications
          Text(
            'Notifications',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Enable notifications'),
              subtitle: const Text('Receive notifications for important events'),
              value: settings.enableNotifications,
              onChanged: (value) {
                ref.read(settingsProvider.notifier).updateSettings(
                      settings.copyWith(enableNotifications: value),
                    );
              },
            ),
          ),
          const SizedBox(height: 32),

          // About
          Text(
            'About',
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('App version'),
                  subtitle: Text(AppConstants.appVersion),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('App name'),
                  subtitle: Text(AppConstants.appName),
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
