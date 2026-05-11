import 'package:flutter/material.dart';
import '../data/models/house_model.dart';
import '../data/models/review_model.dart';
import '../views/splash/splash_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/register_screen.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/home/main_screen.dart';
import '../views/home/house_detail_screen.dart';
import '../views/home/search_screen.dart';
import '../views/home/favorites_screen.dart';
import '../views/home/chat_list_screen.dart';
import '../views/home/chat_screen.dart';
import '../views/home/map_view_screen.dart';
import '../views/home/host_profile_screen.dart';
import '../views/home/all_reviews_screen.dart';
import '../views/owner/add_house_screen.dart';
import '../views/owner/manage_house_screen.dart';
import '../views/owner/edit_house_screen.dart';
import '../views/booking/booking_screen.dart';
import '../views/booking/payment_screen.dart';
import '../views/booking/booking_summary_screen.dart';
import '../views/profile/profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String houseDetail = '/house-detail';
  static const String search = '/search';
  static const String favorites = '/favorites';
  static const String chatList = '/chat-list';
  static const String chatRoom = '/chat-room';
  static const String addHouse = '/add-house';
  static const String manageHouse = '/manage-house';
  static const String editHouse = '/edit-house';
  static const String booking = '/booking';
  static const String bookingSummary = '/booking-summary';
  static const String payment = '/payment';
  static const String profile = '/profile';
  static const String mapView = '/map-view';
  static const String hostProfile = '/host-profile';
  static const String allReviews = '/all-reviews';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case houseDetail:
        final house = settings.arguments as HouseModel;
        return MaterialPageRoute(builder: (_) => HouseDetailScreen(house: house));
      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case chatList:
        return MaterialPageRoute(builder: (_) => const ChatListScreen());
      case chatRoom:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(
            roomId: args['roomId'],
            receiverName: args['receiverName'],
          ),
        );
      case addHouse:
        return MaterialPageRoute(builder: (_) => const AddHouseScreen());
      case manageHouse:
        return MaterialPageRoute(builder: (_) => const ManageHouseScreen());
      case editHouse:
        final house = settings.arguments as HouseModel;
        return MaterialPageRoute(builder: (_) => EditHouseScreen(house: house));
      case booking:
        return MaterialPageRoute(builder: (_) => const BookingScreen());
      case bookingSummary:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => BookingSummaryScreen(
            house: args['house'],
            selectedDates: args['selectedDates'],
          ),
        );
      case payment:
        final amount = settings.arguments as double;
        return MaterialPageRoute(builder: (_) => PaymentScreen(amount: amount));
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case mapView:
        return MaterialPageRoute(builder: (_) => const MapViewScreen());
      case hostProfile:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => HostProfileScreen(
            hostName: args['hostName'],
            hostImage: args['hostImage'],
          ),
        );
      case allReviews:
        final reviews = settings.arguments as List<ReviewModel>;
        return MaterialPageRoute(builder: (_) => AllReviewsScreen(reviews: reviews));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
