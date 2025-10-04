import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/breakpoints.dart';
import '../../../core/utils/extensions.dart';
import '../../../providers/ai_models_provider.dart';
import '../../../providers/settings_provider.dart';

class ApiKeysSection extends ConsumerStatefulWidget {
  const ApiKeysSection({super.key});

  @override
  ConsumerState<ApiKeysSection> createState() => _ApiKeysSectionState();
}

class _ApiKeysSectionState extends ConsumerState<ApiKeysSection> {
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, bool> _obscureText = {};

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aiModels = ref.watch(aiModelsProvider);
    final apiKeys = ref.watch(apiKeysProvider);

    return ListView(
      padding: context.responsivePadding,
      children: [
        // Header
        Text(
          'API Keys',
          style: context.textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Securely store your API keys for each AI service. Keys are stored locally on your device.',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 32),

        // Info Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: context.colorScheme.primary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Your API keys are never sent to our servers and remain completely private.',
                    style: context.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // API Key Fields
        ...aiModels.where((model) => model.requiresApiKey).map((model) {
          _controllers[model.id] ??=
              TextEditingController(text: apiKeys[model.id] ?? '');
          _obscureText[model.id] ??= true;

          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: _buildApiKeyField(
              context,
              modelId: model.id,
              modelName: model.name,
              provider: model.provider,
              hasKey: apiKeys.containsKey(model.id) &&
                  apiKeys[model.id]!.isNotEmpty,
            ),
          );
        }),

        // Help Links
        const SizedBox(height: 16),
        Text(
          'Where to get API keys:',
          style: context.textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        _buildHelpLink(
          context,
          'OpenAI',
          'https://platform.openai.com/api-keys',
        ),
        _buildHelpLink(
          context,
          'Anthropic (Claude)',
          'https://console.anthropic.com/',
        ),
        _buildHelpLink(
          context,
          'Google AI Studio',
          'https://makersuite.google.com/app/apikey',
        ),
        _buildHelpLink(
          context,
          'Perplexity AI',
          'https://www.perplexity.ai/settings/api',
        ),
        _buildHelpLink(
          context,
          'Mistral AI',
          'https://console.mistral.ai/',
        ),
      ],
    );
  }

  Widget _buildApiKeyField(
    BuildContext context, {
    required String modelId,
    required String modelName,
    required String provider,
    required bool hasKey,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    modelName,
                    style: context.textTheme.titleMedium,
                  ),
                  Text(
                    provider,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (hasKey)
              Chip(
                label: const Text('Configured'),
                avatar: const Icon(Icons.check_circle, size: 16),
                backgroundColor: Colors.green.withOpacity(0.1),
                side: BorderSide.none,
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _controllers[modelId],
          obscureText: _obscureText[modelId] ?? true,
          decoration: InputDecoration(
            hintText: 'Enter your $provider API key',
            prefixIcon: const Icon(Icons.key),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    _obscureText[modelId] ?? true
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText[modelId] = !(_obscureText[modelId] ?? true);
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: () => _saveApiKey(context, modelId),
                ),
              ],
            ),
          ),
          onSubmitted: (_) => _saveApiKey(context, modelId),
        ),
      ],
    );
  }

  Widget _buildHelpLink(BuildContext context, String title, String url) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.open_in_new, size: 20),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Clipboard.setData(ClipboardData(text: url));
        context.showSuccessSnackBar('Link copied to clipboard');
      },
    );
  }

  Future<void> _saveApiKey(BuildContext context, String modelId) async {
    final controller = _controllers[modelId];
    if (controller == null || controller.text.trim().isEmpty) {
      // Remove API key if empty
      await ref.read(settingsProvider.notifier).removeApiKey(modelId);
      if (mounted) {
        context.showSnackBar('API key removed');
      }
      return;
    }

    await ref.read(settingsProvider.notifier).saveApiKey(
          modelId,
          controller.text.trim(),
        );

    if (mounted) {
      context.showSuccessSnackBar('API key saved');
    }
  }
}
