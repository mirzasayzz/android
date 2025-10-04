import 'package:uuid/uuid.dart';
import 'chat_message.dart';

class Conversation {
  final String id;
  final String title;
  final String aiModelId;
  final String selectedModel;
  final List<ChatMessage> messages;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  final bool isArchived;
  final List<String> tags;
  final Map<String, dynamic>? metadata;
  final ConversationSettings? settings;

  Conversation({
    String? id,
    required this.title,
    required this.aiModelId,
    required this.selectedModel,
    List<ChatMessage>? messages,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isPinned = false,
    this.isArchived = false,
    List<String>? tags,
    this.metadata,
    this.settings,
  })  : id = id ?? const Uuid().v4(),
        messages = messages ?? [],
        tags = tags ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  int get messageCount => messages.length;
  bool get hasMessages => messages.isNotEmpty;
  
  ChatMessage? get lastMessage => 
      messages.isNotEmpty ? messages.last : null;

  String get preview {
    if (messages.isEmpty) return 'No messages yet';
    final lastMsg = messages.last;
    final content = lastMsg.content;
    return content.length > 100 
        ? '${content.substring(0, 100)}...' 
        : content;
  }

  int get totalTokens {
    return messages
        .where((m) => m.tokenCount != null)
        .fold(0, (sum, m) => sum + m.tokenCount!);
  }

  double get totalCost {
    return messages
        .where((m) => m.costEstimate != null)
        .fold(0.0, (sum, m) => sum + m.costEstimate!);
  }

  Conversation copyWith({
    String? id,
    String? title,
    String? aiModelId,
    String? selectedModel,
    List<ChatMessage>? messages,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPinned,
    bool? isArchived,
    List<String>? tags,
    Map<String, dynamic>? metadata,
    ConversationSettings? settings,
  }) {
    return Conversation(
      id: id ?? this.id,
      title: title ?? this.title,
      aiModelId: aiModelId ?? this.aiModelId,
      selectedModel: selectedModel ?? this.selectedModel,
      messages: messages ?? this.messages,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      tags: tags ?? this.tags,
      metadata: metadata ?? this.metadata,
      settings: settings ?? this.settings,
    );
  }

  Conversation addMessage(ChatMessage message) {
    return copyWith(
      messages: [...messages, message],
      updatedAt: DateTime.now(),
    );
  }

  Conversation updateMessage(String messageId, ChatMessage updatedMessage) {
    final updatedMessages = messages.map((m) {
      return m.id == messageId ? updatedMessage : m;
    }).toList();
    
    return copyWith(
      messages: updatedMessages,
      updatedAt: DateTime.now(),
    );
  }

  Conversation deleteMessage(String messageId) {
    final updatedMessages = messages.where((m) => m.id != messageId).toList();
    return copyWith(
      messages: updatedMessages,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'aiModelId': aiModelId,
      'selectedModel': selectedModel,
      'messages': messages.map((m) => m.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isPinned': isPinned,
      'isArchived': isArchived,
      'tags': tags,
      'metadata': metadata,
      'settings': settings?.toJson(),
    };
  }

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] as String,
      title: json['title'] as String,
      aiModelId: json['aiModelId'] as String,
      selectedModel: json['selectedModel'] as String,
      messages: (json['messages'] as List?)
          ?.map((m) => ChatMessage.fromJson(m as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isPinned: json['isPinned'] as bool? ?? false,
      isArchived: json['isArchived'] as bool? ?? false,
      tags: List<String>.from(json['tags'] as List? ?? []),
      metadata: json['metadata'] as Map<String, dynamic>?,
      settings: json['settings'] != null
          ? ConversationSettings.fromJson(
              json['settings'] as Map<String, dynamic>)
          : null,
    );
  }
}

class ConversationSettings {
  final double temperature;
  final int maxTokens;
  final double topP;
  final double frequencyPenalty;
  final double presencePenalty;
  final List<String>? stopSequences;
  final String? systemPrompt;

  const ConversationSettings({
    this.temperature = 0.7,
    this.maxTokens = 4096,
    this.topP = 1.0,
    this.frequencyPenalty = 0.0,
    this.presencePenalty = 0.0,
    this.stopSequences,
    this.systemPrompt,
  });

  ConversationSettings copyWith({
    double? temperature,
    int? maxTokens,
    double? topP,
    double? frequencyPenalty,
    double? presencePenalty,
    List<String>? stopSequences,
    String? systemPrompt,
  }) {
    return ConversationSettings(
      temperature: temperature ?? this.temperature,
      maxTokens: maxTokens ?? this.maxTokens,
      topP: topP ?? this.topP,
      frequencyPenalty: frequencyPenalty ?? this.frequencyPenalty,
      presencePenalty: presencePenalty ?? this.presencePenalty,
      stopSequences: stopSequences ?? this.stopSequences,
      systemPrompt: systemPrompt ?? this.systemPrompt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'maxTokens': maxTokens,
      'topP': topP,
      'frequencyPenalty': frequencyPenalty,
      'presencePenalty': presencePenalty,
      'stopSequences': stopSequences,
      'systemPrompt': systemPrompt,
    };
  }

  factory ConversationSettings.fromJson(Map<String, dynamic> json) {
    return ConversationSettings(
      temperature: json['temperature'] as double? ?? 0.7,
      maxTokens: json['maxTokens'] as int? ?? 4096,
      topP: json['topP'] as double? ?? 1.0,
      frequencyPenalty: json['frequencyPenalty'] as double? ?? 0.0,
      presencePenalty: json['presencePenalty'] as double? ?? 0.0,
      stopSequences: (json['stopSequences'] as List?)?.cast<String>(),
      systemPrompt: json['systemPrompt'] as String?,
    );
  }
}
