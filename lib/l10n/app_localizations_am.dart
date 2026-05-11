// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'የቤት ኪራይ';

  @override
  String get findYourHome => 'ቤትዎን ይፈልጉ';

  @override
  String get hello => 'ሰላም';

  @override
  String get whereDoYouWantToLive => 'ዛሬ የት መኖር ይፈልጋሉ?';

  @override
  String get searchHint => 'በርዕስ ወይም በአድራሻ ይፈልጉ...';

  @override
  String get filters => 'ማጣሪያዎች';

  @override
  String get category => 'ዓይነት';

  @override
  String get priceRange => 'የዋጋ መጠን';

  @override
  String get minBedrooms => 'ትንሹ የመኝታ ክፍል ብዛት';

  @override
  String get showResults => 'ውጤቶችን አሳይ';

  @override
  String get favorites => 'ተወዳጆች';

  @override
  String get messages => 'መልዕክቶች';

  @override
  String get profile => 'መገለጫ';

  @override
  String get bookings => 'ቦታ ማስያዣዎች';

  @override
  String get logout => 'ውጣ';

  @override
  String get language => 'ቋንቋ';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get english => 'እንግሊዝኛ';

  @override
  String get accountSettings => 'የመለያ ቅንብሮች';

  @override
  String get personalInfo => 'የግል መረጃ';

  @override
  String get notifications => 'ማሳወቂያዎች';

  @override
  String get security => 'ደህንነት እና የይለፍቃል';

  @override
  String get hosting => 'አከራይ';

  @override
  String get manageListings => 'ቤቶችን ያስተዳድሩ';

  @override
  String get addNewProperty => 'አዲስ ቤት ያክሉ';

  @override
  String get activity => 'እንቅስቃሴ';

  @override
  String get bookingHistory => 'የቦታ ማስያዣ ታሪክ';

  @override
  String get myFavorites => 'የእኔ ተወዳጆች';

  @override
  String get payments => 'ክፍያዎች';

  @override
  String get support => 'ድጋፍ';

  @override
  String get helpCenter => 'የእርዳታ ማዕከል';

  @override
  String get aboutApp => 'ስለ አፑ';

  @override
  String get noUserData => 'የተጠቃሚ መረጃ አልተገኘም።';

  @override
  String get goToLogin => 'ወደ መግቢያ ይሂዱ';

  @override
  String get verifiedOwner => 'የተረጋገጠ አከራይ';

  @override
  String get messageOwner => 'ባለቤቱን ያነጋግሩ';

  @override
  String get selectDatesHint => 'የመግቢያ እና መውጫ ቀናትን ይምረጡ';

  @override
  String get change => 'ቀይር';

  @override
  String get aboutThisHome => 'ስለ ቤቱ';

  @override
  String get location => 'ቦታ';

  @override
  String get reviews => 'አስተያየቶች';

  @override
  String get writeAReview => 'አስተያየት ይጻፉ';

  @override
  String get totalPrice => 'ጠቅላላ ዋጋ';

  @override
  String get bookNow => 'ቦታ ያስይዙ';

  @override
  String get selectDates => 'ቀን ይምረጡ';

  @override
  String bedroomsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count መኝታ ክፍሎች',
      one: '1 መኝታ ክፍል',
    );
    return '$_temp0';
  }

  @override
  String bathroomsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count መታጠቢያ ቤቶች',
      one: '1 መታጠቢያ ቤት',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsYet => 'እስካሁን ምንም አስተያየት የለም። የመጀመሪያው ይሁኑ!';

  @override
  String get shareExperience => 'ልምድዎን ያካፍሉ...';

  @override
  String get submit => 'ላክ';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get loginToReview => 'አስተያየት ለመጻፍ እባክዎ ይግቡ';

  @override
  String get loginToMessage => 'ባለቤቱን ለማነጋገር እባክዎ ይግቡ';

  @override
  String get cannotMessageSelf => 'ራስዎን ማነጋገር አይችሉም';

  @override
  String get errorStartingChat => 'ንግግር ለመጀመር ስህተት ተከስቷል';

  @override
  String get noHousesFoundMatching => 'ከእርስዎ ምርጫ ጋር የሚዛመድ ቤት አልተገኘም';

  @override
  String get tryAdjustingFilters => 'እባክዎ ፍለጋዎን ወይም ማጣሪያዎን ያስተካክሉ';

  @override
  String get clearAll => 'ሁሉንም አጽዳ';

  @override
  String get beds => 'አልጋዎች';

  @override
  String get all => 'ሁሉም';

  @override
  String get apartment => 'አፓርታማ';

  @override
  String get house => 'ቤት';

  @override
  String get villa => 'ቪላ';

  @override
  String get studio => 'ስቱዲዮ';

  @override
  String get login => 'ግባ';

  @override
  String get register => 'ተመዝገብ';

  @override
  String get email => 'ኢሜይል';

  @override
  String get password => 'ይለፍ ቃል';

  @override
  String get forgotPassword => 'ይለፍ ቃል ረስተዋል?';

  @override
  String get dontHaveAccount => 'መለያ የለዎትም?';

  @override
  String get alreadyHaveAccount => 'ቀድሞ መለያ አለዎት?';

  @override
  String get fullName => 'ሙሉ ስም';

  @override
  String get phoneNumber => 'ስልክ ቁጥር';

  @override
  String get role => 'ሚና';

  @override
  String get owner => 'አከራይ';

  @override
  String get renter => 'ተከራይ';

  @override
  String get title => 'ርዕስ';

  @override
  String get description => 'መግለጫ';

  @override
  String get address => 'አድራሻ';

  @override
  String get price => 'ዋጋ';

  @override
  String get imageUrls => 'የምስል አድራሻዎች';

  @override
  String get isAvailable => 'ይገኛል';

  @override
  String get addHouse => 'ቤት አክል';

  @override
  String get editHouse => 'ቤት አስተካክል';

  @override
  String get update => 'አድስ';

  @override
  String get delete => 'ሰርዝ';

  @override
  String get confirmDelete => 'ይህን ቤት ለመሰረዝ እርግጠኛ ነዎት?';

  @override
  String get payment => 'ክፍያ';

  @override
  String get payWith => 'በዚህ ይክፈሉ';

  @override
  String get amount => 'መጠን';

  @override
  String get success => 'ተሳክቷል';

  @override
  String get error => 'ስህተት';

  @override
  String get welcomeMessage => 'እንኳን ደህና መጡ';

  @override
  String get myBookings => 'የእኔ ማስያዣዎች';

  @override
  String get dates => 'ቀኖች';

  @override
  String get confirmed => 'የተረጋገጠ';

  @override
  String get pending => 'በመጠባበቅ ላይ';

  @override
  String get cancelled => 'የተሰረዘ';

  @override
  String get downloadInvoice => 'ደረሰኝ አውርድ';

  @override
  String get noFavoritesYet => 'እስካሁን ምንም ተወዳጅ የለም';

  @override
  String get saveHousesToSee => 'የወደዷቸውን ቤቶች እዚህ ለማየት ያስቀምጡ።';

  @override
  String get inbox => 'መልዕክት ሳጥን';

  @override
  String get noMessagesYet => 'እስካሁን ምንም መልዕክት የለም';

  @override
  String get startConversation => 'ከቤት ባለቤቶች ጋር ንግግር ይጀምሩ።';

  @override
  String get darkMode => 'የጨለማ ገጽታ';

  @override
  String get pleaseLoginToViewMessages => 'መልዕክቶችን ለማየት እባክዎ ይግቡ';
}
