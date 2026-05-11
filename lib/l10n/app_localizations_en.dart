// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rental House';

  @override
  String get findYourHome => 'Find Your Home';

  @override
  String get hello => 'Hello';

  @override
  String get whereDoYouWantToLive => 'Where do you want to live today?';

  @override
  String get searchHint => 'Search by title or address...';

  @override
  String get filters => 'Filters';

  @override
  String get category => 'Category';

  @override
  String get priceRange => 'Price Range';

  @override
  String get minBedrooms => 'Minimum Bedrooms';

  @override
  String get showResults => 'Show Results';

  @override
  String get favorites => 'Favorites';

  @override
  String get messages => 'Messages';

  @override
  String get profile => 'Profile';

  @override
  String get bookings => 'Bookings';

  @override
  String get logout => 'Logout';

  @override
  String get language => 'Language';

  @override
  String get amharic => 'Amharic';

  @override
  String get english => 'English';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get personalInfo => 'Personal Information';

  @override
  String get notifications => 'Notifications';

  @override
  String get security => 'Security & Password';

  @override
  String get hosting => 'Hosting';

  @override
  String get manageListings => 'Manage Listings';

  @override
  String get addNewProperty => 'Add New Property';

  @override
  String get activity => 'Activity';

  @override
  String get bookingHistory => 'Booking History';

  @override
  String get myFavorites => 'My Favorites';

  @override
  String get payments => 'Payments';

  @override
  String get support => 'Support';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get aboutApp => 'About App';

  @override
  String get noUserData => 'No user data found.';

  @override
  String get goToLogin => 'Go to Login';

  @override
  String get verifiedOwner => 'Verified Owner';

  @override
  String get messageOwner => 'Message Owner';

  @override
  String get selectDatesHint => 'Select Check-in & Check-out Dates';

  @override
  String get change => 'Change';

  @override
  String get aboutThisHome => 'About this home';

  @override
  String get location => 'Location';

  @override
  String get reviews => 'Reviews';

  @override
  String get writeAReview => 'Write a review';

  @override
  String get totalPrice => 'Total Price';

  @override
  String get bookNow => 'Book Now';

  @override
  String get selectDates => 'Select Dates';

  @override
  String bedroomsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bedrooms',
      one: '1 Bedroom',
    );
    return '$_temp0';
  }

  @override
  String bathroomsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bathrooms',
      one: '1 Bathroom',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsYet => 'No reviews yet. Be the first to review!';

  @override
  String get shareExperience => 'Share your experience...';

  @override
  String get submit => 'Submit';

  @override
  String get cancel => 'Cancel';

  @override
  String get loginToReview => 'Please login to write a review';

  @override
  String get loginToMessage => 'Please login to message the owner';

  @override
  String get cannotMessageSelf => 'You cannot message yourself';

  @override
  String get errorStartingChat => 'Error starting chat';

  @override
  String get noHousesFoundMatching => 'No houses found matching your criteria';

  @override
  String get tryAdjustingFilters => 'Try adjusting your search or filters';

  @override
  String get clearAll => 'Clear All';

  @override
  String get beds => 'Beds';

  @override
  String get all => 'All';

  @override
  String get apartment => 'Apartment';

  @override
  String get house => 'House';

  @override
  String get villa => 'Villa';

  @override
  String get studio => 'Studio';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get fullName => 'Full Name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get role => 'Role';

  @override
  String get owner => 'Owner';

  @override
  String get renter => 'Renter';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get address => 'Address';

  @override
  String get price => 'Price';

  @override
  String get imageUrls => 'Image URLs';

  @override
  String get isAvailable => 'Is Available';

  @override
  String get addHouse => 'Add House';

  @override
  String get editHouse => 'Edit House';

  @override
  String get update => 'Update';

  @override
  String get delete => 'Delete';

  @override
  String get confirmDelete => 'Are you sure you want to delete this house?';

  @override
  String get payment => 'Payment';

  @override
  String get payWith => 'Pay with';

  @override
  String get amount => 'Amount';

  @override
  String get success => 'Success';

  @override
  String get error => 'Error';

  @override
  String get welcomeMessage => 'Welcome Back';

  @override
  String get myBookings => 'My Bookings';

  @override
  String get dates => 'Dates';

  @override
  String get confirmed => 'Confirmed';

  @override
  String get pending => 'Pending';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get downloadInvoice => 'Download Invoice';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get saveHousesToSee => 'Save houses you like to see them here.';

  @override
  String get inbox => 'Inbox';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get startConversation => 'Start a conversation with house owners.';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get pleaseLoginToViewMessages => 'Please login to view your messages';
}
