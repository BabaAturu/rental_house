import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';
import '../sources/firestore_service.dart';

class ChatRepository {
  final FirestoreService _firestoreService;

  ChatRepository(this._firestoreService);

  /// Get or create a chat room between two users for a specific house.
  Future<String> getOrCreateChatRoom(String user1, String user2, String houseId) async {
    final participants = [user1, user2]..sort();
    
    // Check if room exists
    final rooms = await FirebaseFirestore.instance
        .collection('chatRooms')
        .where('participants', isEqualTo: participants)
        .where('houseId', isEqualTo: houseId)
        .get();

    if (rooms.docs.isNotEmpty) {
      return rooms.docs.first.id;
    }

    // Create new room
    final roomId = '${participants[0]}_${participants[1]}_$houseId';
    final chatRoom = ChatRoomModel(
      id: roomId,
      participants: participants,
      lastMessage: '',
      lastMessageTime: DateTime.now(),
      houseId: houseId,
    );

    await _firestoreService.setData(
      path: 'chatRooms/$roomId',
      data: chatRoom.toMap(),
    );

    return roomId;
  }

  /// Stream of messages for a specific chat room.
  Stream<List<MessageModel>> getMessages(String roomId) {
    return _firestoreService.collectionStream(
      path: 'chatRooms/$roomId/messages',
      builder: (data, id) => MessageModel.fromMap(data, id),
      queryBuilder: (query) => query.orderBy('timestamp', descending: true),
    );
  }

  /// Stream of chat rooms for a specific user.
  Stream<List<ChatRoomModel>> getUserChatRooms(String userId) {
    return _firestoreService.collectionStream(
      path: 'chatRooms',
      builder: (data, id) => ChatRoomModel.fromMap(data, id),
      queryBuilder: (query) => query.where('participants', arrayContains: userId)
          .orderBy('lastMessageTime', descending: true),
    );
  }

  /// Send a message in a chat room.
  Future<void> sendMessage(String roomId, MessageModel message) async {
    // Add message to sub-collection
    await FirebaseFirestore.instance
        .collection('chatRooms')
        .doc(roomId)
        .collection('messages')
        .add(message.toMap());

    // Update last message in room
    await _firestoreService.updateData(
      path: 'chatRooms/$roomId',
      data: {
        'lastMessage': message.text,
        'lastMessageTime': Timestamp.fromDate(message.timestamp),
      },
    );
  }
}
