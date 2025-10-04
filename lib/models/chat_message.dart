import 'package:uuid/uuid.dart';

enum MessageRole {
  user,
  assistant,
  system,
}

enum MessageStatus {
  sending,
  sent,
  error,
  streaming,
}

enum MessageContentType {
  text,
  code,
  image,
  file,
  mixed,
}

class ChatMessage {
  final String id;
  final String conversationId;
  final MessageRole role;
  final String content;
  final MessageContentType contentType;
  final MessageStatus status;
  final DateTime timestamp;
  final String? error;
  final Map<String, dynamic>? metadata;
  final List<MessageAttachment>? attachments;
  final int? tokenCount;
  final double? costEstimate;

  ChatMessage({
    String? id,
    required this.conversationId,
    required this.role,
    required this.content,
    this.contentType = MessageContentType.text,
    this.status = MessageStatus.sent,
    DateTime? timestamp,
    this.error,
    this.metadata,
    this.attachments,
    this.tokenCount,
    this.costEstimate,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();

  bool get isUser => role == MessageRole.user;
  bool get isAssistant => role == MessageRole.assistant;
  bool get hasError => status == MessageStatus.error;
  bool get isStreaming => status == MessageStatus.streaming;
  bool get hasAttachments => attachments != null && attachments!.isNotEmpty;

  ChatMessage copyWith({
    String? id,
    String? conversationId,
    MessageRole? role,
    String? content,
    MessageContentType? contentType,
    MessageStatus? status,
    DateTime? timestamp,
    String? error,
    Map<String, dynamic>? metadata,
    List<MessageAttachment>? attachments,
    int? tokenCount,
    double? costEstimate,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      role: role ?? this.role,
      content: content ?? this.content,
      contentType: contentType ?? this.contentType,
      status: status ?? this.status,
      timestamp: timestamp ?? this.timestamp,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      attachments: attachments ?? this.attachments,
      tokenCount: tokenCount ?? this.tokenCount,
      costEstimate: costEstimate ?? this.costEstimate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversationId': conversationId,
      'role': role.name,
      'content': content,
      'contentType': contentType.name,
      'status': status.name,
      'timestamp': timestamp.toIso8601String(),
      'error': error,
      'metadata': metadata,
      'attachments': attachments?.map((a) => a.toJson()).toList(),
      'tokenCount': tokenCount,
      'costEstimate': costEstimate,
    };
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] as String,
      conversationId: json['conversationId'] as String,
      role: MessageRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => MessageRole.user,
      ),
      content: json['content'] as String,
      contentType: MessageContentType.values.firstWhere(
        (e) => e.name == json['contentType'],
        orElse: () => MessageContentType.text,
      ),
      status: MessageStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => MessageStatus.sent,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
      error: json['error'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      attachments: (json['attachments'] as List?)
          ?.map((a) => MessageAttachment.fromJson(a as Map<String, dynamic>))
          .toList(),
      tokenCount: json['tokenCount'] as int?,
      costEstimate: json['costEstimate'] as double?,
    );
  }
}

class MessageAttachment {
  final String id;
  final String name;
  final String type;
  final String? url;
  final String? localPath;
  final int? size;
  final Map<String, dynamic>? metadata;

  MessageAttachment({
    String? id,
    required this.name,
    required this.type,
    this.url,
    this.localPath,
    this.size,
    this.metadata,
  }) : id = id ?? const Uuid().v4();

  bool get isImage => type.startsWith('image/');
  bool get isDocument => type.contains('document') || type.contains('pdf');
  bool get isCode => type.contains('code') || type.contains('text');

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'url': url,
      'localPath': localPath,
      'size': size,
      'metadata': metadata,
    };
  }

  factory MessageAttachment.fromJson(Map<String, dynamic> json) {
    return MessageAttachment(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      url: json['url'] as String?,
      localPath: json['localPath'] as String?,
      size: json['size'] as int?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
}
