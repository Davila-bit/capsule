class MessageModel {
  final String id;
  final String userId;
  final String userName;
  final String message;
  final DateTime sentAt;
  final DateTime unlockAt;
  final String boardId;
  final bool isUnlocked;

  MessageModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.message,
    required this.sentAt,
    required this.unlockAt,
    required this.boardId,
    this.isUnlocked = false,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? 'Unknown',
      message: map['message'] ?? '',
      sentAt: map['sentAt']?.toDate() ?? DateTime.now(),
      unlockAt: map['unlockAt']?.toDate() ?? DateTime.now(),
      boardId: map['boardId'] ?? '',
      isUnlocked: map['isUnlocked'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'message': message,
      'sentAt': sentAt,
      'unlockAt': unlockAt,
      'boardId': boardId,
      'isUnlocked': isUnlocked,
    };
  }

  bool get canBeUnlocked => DateTime.now().isAfter(unlockAt);
}
