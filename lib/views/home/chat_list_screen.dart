import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../data/models/message_model.dart';
import '../../data/repositories/chat_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../l10n/app_localizations.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final chatRepo = context.read<ChatRepository>();
    final authRepo = context.read<AuthRepository>();
    final currentUser = authRepo.currentUser;

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.messages)),
        body: Center(child: Text(l10n.pleaseLoginToViewMessages)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.messages),
        elevation: 0,
      ),
      body: StreamBuilder<List<ChatRoomModel>>(
        stream: chatRepo.getUserChatRooms(currentUser.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final rooms = snapshot.data ?? [];

          if (rooms.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noMessagesYet,
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            itemCount: rooms.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final room = rooms[index];
              // In a real app, you'd fetch the other participant's name
              final otherParticipant = room.participants.firstWhere((id) => id != currentUser.uid);

              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text("Chat with Owner"), // Should be owner's name
                subtitle: Text(
                  room.lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  DateFormat.jm().format(room.lastMessageTime),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(
                        roomId: room.id,
                        receiverName: "House Owner",
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
