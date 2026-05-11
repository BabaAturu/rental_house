import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'firebase_options.dart';
import 'data/sources/firestore_service.dart';
import 'data/sources/firebase_auth_service.dart';
import 'data/sources/notification_service.dart';
import 'data/sources/storage_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/booking_repository.dart';
import 'data/repositories/house_repository.dart';
import 'data/repositories/chat_repository.dart';
import 'data/repositories/review_repository.dart';
import 'viewmodels/booking/booking_viewmodel.dart';
import 'viewmodels/house/house_viewmodel.dart';
import 'viewmodels/house/add_house_viewmodel.dart';
import 'viewmodels/house/favorite_viewmodel.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization error: $e");
  }

  final notificationService = NotificationService();
  await notificationService.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        Provider.value(value: notificationService),
        Provider(create: (_) => FirestoreService()),
        Provider(create: (_) => FirebaseAuthService()),
        Provider(create: (_) => StorageService()),
        ProxyProvider3<FirebaseAuthService, FirestoreService, NotificationService, AuthRepository>(
          update: (_, authService, firestoreService, notificationService, __) =>
              AuthRepository(authService, firestoreService, notificationService),
        ),
        ProxyProvider<FirestoreService, HouseRepository>(
          update: (_, firestoreService, __) => HouseRepository(firestoreService),
        ),
        ProxyProvider<FirestoreService, BookingRepository>(
          update: (_, firestoreService, __) => BookingRepository(firestoreService),
        ),
        ProxyProvider<FirestoreService, ChatRepository>(
          update: (_, firestoreService, __) => ChatRepository(firestoreService),
        ),
        ProxyProvider<FirestoreService, ReviewRepository>(
          update: (_, firestoreService, __) => ReviewRepository(firestoreService),
        ),
        ChangeNotifierProvider<BookingViewModel>(
          create: (context) => BookingViewModel(context.read<BookingRepository>()),
        ),
        ChangeNotifierProvider<FavoriteViewModel>(
          create: (context) => FavoriteViewModel(),
        ),
        ChangeNotifierProxyProvider<AuthRepository, HouseViewModel>(
          create: (context) => HouseViewModel(
            context.read<HouseRepository>(),
            context.read<StorageService>(),
            context.read<AuthRepository>(),
          ),
          update: (context, authRepo, previous) => previous!,
        ),
        ChangeNotifierProxyProvider<AuthRepository, AddHouseViewModel>(
          create: (context) => AddHouseViewModel(
            context.read<HouseRepository>(),
            context.read<StorageService>(),
            context.read<AuthRepository>(),
          ),
          update: (context, authRepo, previous) {
            previous!.updateAuthRepo(authRepo);
            return previous;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}
