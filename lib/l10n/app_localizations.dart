import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id')
  ];

  /// No description provided for @onBoardTitleText.
  ///
  /// In en, this message translates to:
  /// **'Find Your New Favorite Sports Gear at Our Thrift Shop'**
  String get onBoardTitleText;

  /// No description provided for @shopNowText.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNowText;

  /// No description provided for @startSellingText.
  ///
  /// In en, this message translates to:
  /// **'Start Selling'**
  String get startSellingText;

  /// No description provided for @signupText.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signupText;

  /// No description provided for @iHaveAnAccountText.
  ///
  /// In en, this message translates to:
  /// **'I Have an account'**
  String get iHaveAnAccountText;

  /// No description provided for @forgotPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordText;

  /// No description provided for @didntHaveAccountText.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get didntHaveAccountText;

  /// No description provided for @firstNameText.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstNameText;

  /// No description provided for @lastNameText.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastNameText;

  /// No description provided for @emailText.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailText;

  /// No description provided for @passwordText.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordText;

  /// No description provided for @passwordStrengthText.
  ///
  /// In en, this message translates to:
  /// **'Password strength'**
  String get passwordStrengthText;

  /// No description provided for @weakText.
  ///
  /// In en, this message translates to:
  /// **'weak'**
  String get weakText;

  /// No description provided for @excellentText.
  ///
  /// In en, this message translates to:
  /// **'excellent'**
  String get excellentText;

  /// No description provided for @mustBe8CharacterText.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 8 characters'**
  String get mustBe8CharacterText;

  /// No description provided for @cannotIncludeNameEmailText.
  ///
  /// In en, this message translates to:
  /// **'Can not include your name or email address'**
  String get cannotIncludeNameEmailText;

  /// No description provided for @mustIncludeSymbolNumberText.
  ///
  /// In en, this message translates to:
  /// **'Must have at least one symbol or number'**
  String get mustIncludeSymbolNumberText;

  /// No description provided for @cannotContainSpaceText.
  ///
  /// In en, this message translates to:
  /// **'Can not contain spaces'**
  String get cannotContainSpaceText;

  /// No description provided for @agreeContinueText.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get agreeContinueText;

  /// No description provided for @haveAccountQuestionText.
  ///
  /// In en, this message translates to:
  /// **'Have an account? '**
  String get haveAccountQuestionText;

  /// No description provided for @loginText.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginText;

  /// No description provided for @searchText.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchText;

  /// No description provided for @locationText.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationText;

  /// No description provided for @brandText.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brandText;

  /// No description provided for @categoryText.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryText;

  /// No description provided for @homeText.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeText;

  /// No description provided for @chatText.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatText;

  /// No description provided for @uploadText.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadText;

  /// No description provided for @updatesText.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get updatesText;

  /// No description provided for @profileText.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileText;

  /// No description provided for @addProductDetailText.
  ///
  /// In en, this message translates to:
  /// **'Add product detail'**
  String get addProductDetailText;

  /// No description provided for @aboutProductText.
  ///
  /// In en, this message translates to:
  /// **'About Product'**
  String get aboutProductText;

  /// No description provided for @addImageVideoText.
  ///
  /// In en, this message translates to:
  /// **'Add image/video'**
  String get addImageVideoText;

  /// No description provided for @productListingTitleText.
  ///
  /// In en, this message translates to:
  /// **'Product Listing Title'**
  String get productListingTitleText;

  /// No description provided for @inputProductNameText.
  ///
  /// In en, this message translates to:
  /// **'Input your listing title/product name'**
  String get inputProductNameText;

  /// No description provided for @productDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'Product Description'**
  String get productDescriptionText;

  /// No description provided for @productConditionText.
  ///
  /// In en, this message translates to:
  /// **'Product Condition'**
  String get productConditionText;

  /// No description provided for @priceText.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceText;

  /// No description provided for @inputProductPriceText.
  ///
  /// In en, this message translates to:
  /// **'Input price of your product'**
  String get inputProductPriceText;

  /// No description provided for @productSizeText.
  ///
  /// In en, this message translates to:
  /// **'Product Size'**
  String get productSizeText;

  /// No description provided for @widthText.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get widthText;

  /// No description provided for @widthHintText.
  ///
  /// In en, this message translates to:
  /// **'Input product width (include packaging)'**
  String get widthHintText;

  /// No description provided for @lengthText.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get lengthText;

  /// No description provided for @lengthHintText.
  ///
  /// In en, this message translates to:
  /// **'Input product length (include packaging)'**
  String get lengthHintText;

  /// No description provided for @heightText.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get heightText;

  /// No description provided for @heightHintText.
  ///
  /// In en, this message translates to:
  /// **'Input product height (include packaging)'**
  String get heightHintText;

  /// No description provided for @weightText.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightText;

  /// No description provided for @weightHintText.
  ///
  /// In en, this message translates to:
  /// **'Input product height (include packaging)'**
  String get weightHintText;

  /// No description provided for @moreDetailText.
  ///
  /// In en, this message translates to:
  /// **'More Detail'**
  String get moreDetailText;

  /// No description provided for @showText.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showText;

  /// No description provided for @moreDetailDescription.
  ///
  /// In en, this message translates to:
  /// **'Optional information, but it will help buyers to find your listing easier and ask fewer questions.'**
  String get moreDetailDescription;

  /// No description provided for @brandOptionalText.
  ///
  /// In en, this message translates to:
  /// **'Brand (optional)'**
  String get brandOptionalText;

  /// No description provided for @chooseBrandHintText.
  ///
  /// In en, this message translates to:
  /// **'- Choose brand of the item -'**
  String get chooseBrandHintText;

  /// No description provided for @materialOptionalText.
  ///
  /// In en, this message translates to:
  /// **'Material (optional)'**
  String get materialOptionalText;

  /// No description provided for @chooseMaterialHintText.
  ///
  /// In en, this message translates to:
  /// **'- Choose material -'**
  String get chooseMaterialHintText;

  /// No description provided for @stockOptionalText.
  ///
  /// In en, this message translates to:
  /// **'Stock (optional)'**
  String get stockOptionalText;

  /// No description provided for @stockHintText.
  ///
  /// In en, this message translates to:
  /// **'Input stock'**
  String get stockHintText;

  /// No description provided for @dealMethod.
  ///
  /// In en, this message translates to:
  /// **'Deal method'**
  String get dealMethod;

  /// No description provided for @dealMethodDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose deal method that you preferred.'**
  String get dealMethodDescription;

  /// No description provided for @saveToDraftText.
  ///
  /// In en, this message translates to:
  /// **'Save to draft'**
  String get saveToDraftText;

  /// No description provided for @uploadProductText.
  ///
  /// In en, this message translates to:
  /// **'Upload Product'**
  String get uploadProductText;

  /// No description provided for @allText.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allText;

  /// No description provided for @fromSellerText.
  ///
  /// In en, this message translates to:
  /// **'From Seller'**
  String get fromSellerText;

  /// No description provided for @fromBuyerText.
  ///
  /// In en, this message translates to:
  /// **'From Buyer'**
  String get fromBuyerText;

  /// No description provided for @myProfileText.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfileText;

  /// No description provided for @allListingText.
  ///
  /// In en, this message translates to:
  /// **'All Listing'**
  String get allListingText;

  /// No description provided for @availableText.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableText;

  /// No description provided for @soldText.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get soldText;

  /// No description provided for @memberSinceText.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSinceText;

  /// No description provided for @listingText.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get listingText;

  /// No description provided for @newOrderText.
  ///
  /// In en, this message translates to:
  /// **'New Order'**
  String get newOrderText;

  /// No description provided for @transactionText.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transactionText;

  /// No description provided for @myEarningText.
  ///
  /// In en, this message translates to:
  /// **'My Earnings'**
  String get myEarningText;

  /// No description provided for @myOrderText.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrderText;

  /// No description provided for @settingText.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingText;

  /// No description provided for @editProfileText.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileText;

  /// No description provided for @myAddressListText.
  ///
  /// In en, this message translates to:
  /// **'My Address List'**
  String get myAddressListText;

  /// No description provided for @notificationText.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationText;

  /// No description provided for @changePasswordText.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordText;

  /// No description provided for @blockedText.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedText;

  /// No description provided for @requestAccountDeletionText.
  ///
  /// In en, this message translates to:
  /// **'Request account deletion'**
  String get requestAccountDeletionText;

  /// No description provided for @helpCenterText.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenterText;

  /// No description provided for @ourCustomerServiceText.
  ///
  /// In en, this message translates to:
  /// **'Our Customer Service'**
  String get ourCustomerServiceText;

  /// No description provided for @signoutText.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signoutText;

  /// No description provided for @languageText.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageText;

  /// No description provided for @usersText.
  ///
  /// In en, this message translates to:
  /// **'users'**
  String get usersText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
