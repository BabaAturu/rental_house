import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../sources/firebase_auth_service.dart';
import '../sources/firestore_service.dart';
import '../sources/notification_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Repository class handling authentication logic and user data persistence.
class AuthRepository {
  final FirebaseAuthService _authService;
  final FirestoreService _firestoreService;
  final NotificationService _notificationService;

  AuthRepository(this._authService, this._firestoreService, this._notificationService);

  /// Listens to authentication state changes (logged in/out).
  Stream<User?> get authStateChanges => _authService.authStateChanges;

  User? get currentUser => _authService.currentUser;

  /// Fetches the current user's profile data from Firestore.
  Future<UserModel?> getCurrentUserModel() async {
    final user = _authService.currentUser;
    if (user != null) {
      return await getUserById(user.uid);
    }
    return null;
  }

  /// Fetches any user's profile data by their ID.
  Future<UserModel?> getUserById(String uid) async {
    try {
      return await _firestoreService.getDocument(
        path: 'users/$uid',
        builder: (data, id) => UserModel.fromMap(data),
      );
    } catch (e) {
      return null;
    }
  }

  /// Signs in a user with email and password and updates their FCM token for notifications.
  Future<void> signIn(String email, String password) async {
    final credential = await _authService.signIn(email, password);
    if (credential.user != null) {
      await _updateFcmToken(credential.user!.uid);
    }
  }

  /// Registers a new user, saves their profile to Firestore, and stores their FCM token.
  Future<void> signUp(UserModel user, String password) async {
    final credential = await _authService.signUp(user.email, password);
    if (credential.user != null) {
      final fcmToken = await _notificationService.getToken();
      final newUser = user.copyWith(
        uid: credential.user!.uid,
        fcmToken: fcmToken,
      );
      await _firestoreService.setData(
        path: 'users/${newUser.uid}',
        data: newUser.toMap(),
      );
    }
  }

  /// Logs out the current user.
  Future<void> signOut() async {
    await _authService.signOut();
  }

  /// Toggles a house ID in the user's favorites list.
  Future<void> toggleFavorite(String houseId) async {
    final user = _authService.currentUser;
    if (user == null) return;

    final userDoc = await getCurrentUserModel();
    if (userDoc == null) return;

    List<String> newFavorites = List.from(userDoc.favorites);
    if (newFavorites.contains(houseId)) {
      newFavorites.remove(houseId);
    } else {
      newFavorites.add(houseId);
    }

    await _firestoreService.updateData(
      path: 'users/${user.uid}',
      data: {'favorites': newFavorites},
    );
  }

  /// Fetches the current device's FCM token and saves it to the user's document.
  Future<void> _updateFcmToken(String uid) async {
    final token = await _notificationService.getToken();
    if (token != null) {
      await _firestoreService.updateData(
        path: 'users/$uid',
        data: {'fcmToken': token},
      );
    }
  }
}
