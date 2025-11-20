import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../config/theme.dart';
import '../models/board_model.dart';
import '../models/message_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class ChatScreen extends StatefulWidget {
  final BoardModel board;

  const ChatScreen({super.key, required this.board});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _firestoreService = FirestoreService();
  final _authService = AuthService();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final user = _authService.currentUser;
    if (user == null) return;

    final userData = await _authService.getUserData(user.uid);
    final userName = userData?.displayName ?? 'Anonymous';

    try {
      await _firestoreService.sendMessage(
        boardId: widget.board.id,
        userId: user.uid,
        userName: userName,
        message: _messageController.text.trim(),
      );

      _messageController.clear();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Message sent! It will unlock in 1 year.'),
            backgroundColor: CatppuccinMocha.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send message: ${e.toString()}'),
            backgroundColor: CatppuccinMocha.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CatppuccinMocha.base,
      appBar: AppBar(
        title: Row(
          children: [
            Icon(widget.board.icon, color: widget.board.color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                widget.board.name,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<MessageModel>>(
              stream: _firestoreService.getMessages(widget.board.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: CatppuccinMocha.mauve,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                      style: const TextStyle(color: CatppuccinMocha.red),
                    ),
                  );
                }

                final messages = snapshot.data ?? [];

                if (messages.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          widget.board.icon,
                          size: 64,
                          color: CatppuccinMocha.overlay0,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No messages yet',
                          style: TextStyle(
                            color: CatppuccinMocha.subtext1,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Send your first time capsule message!',
                          style: TextStyle(
                            color: CatppuccinMocha.overlay1,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isCurrentUser = message.userId == _authService.currentUser?.uid;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildMessageCard(message, isCurrentUser),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: CatppuccinMocha.mantle,
              border: Border(
                top: BorderSide(color: CatppuccinMocha.surface0, width: 1),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: CatppuccinMocha.text),
                      decoration: InputDecoration(
                        hintText: 'Write a message to your future self...',
                        hintStyle: const TextStyle(color: CatppuccinMocha.overlay0),
                        filled: true,
                        fillColor: CatppuccinMocha.surface0,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: CatppuccinMocha.mauve,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: CatppuccinMocha.crust),
                      onPressed: _sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageCard(MessageModel message, bool isCurrentUser) {
    final dateFormat = DateFormat('MMM d, y h:mm a');
    final unlockFormat = DateFormat('MMM d, y');

    return Container(
      decoration: BoxDecoration(
        color: CatppuccinMocha.surface0,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrentUser ? CatppuccinMocha.mauve.withValues(alpha: 0.3) : CatppuccinMocha.surface2,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isCurrentUser ? CatppuccinMocha.mauve.withValues(alpha: 0.2) : CatppuccinMocha.blue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  message.userName,
                  style: TextStyle(
                    color: isCurrentUser ? CatppuccinMocha.mauve : CatppuccinMocha.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                message.isUnlocked ? Icons.lock_open : Icons.lock,
                size: 16,
                color: message.isUnlocked ? CatppuccinMocha.green : CatppuccinMocha.yellow,
              ),
              const SizedBox(width: 4),
              Text(
                message.isUnlocked ? 'Unlocked' : 'Locked',
                style: TextStyle(
                  color: message.isUnlocked ? CatppuccinMocha.green : CatppuccinMocha.yellow,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (message.isUnlocked)
            Text(
              message.message,
              style: const TextStyle(
                color: CatppuccinMocha.text,
                fontSize: 15,
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: CatppuccinMocha.surface1,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: CatppuccinMocha.yellow.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.schedule, color: CatppuccinMocha.yellow, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This message will unlock on ${unlockFormat.format(message.unlockAt)}',
                      style: const TextStyle(
                        color: CatppuccinMocha.subtext1,
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 14,
                color: CatppuccinMocha.overlay1,
              ),
              const SizedBox(width: 4),
              Text(
                'Sent: ${dateFormat.format(message.sentAt)}',
                style: const TextStyle(
                  color: CatppuccinMocha.overlay1,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
