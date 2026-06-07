import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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
    Locale('ca'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ca, this message translates to:
  /// **'Exemple d\'internacionalització'**
  String get appTitle;

  /// No description provided for @screenTitle.
  ///
  /// In ca, this message translates to:
  /// **'Carret localitzat'**
  String get screenTitle;

  /// No description provided for @cartHeading.
  ///
  /// In ca, this message translates to:
  /// **'Productes del carret'**
  String get cartHeading;

  /// No description provided for @cartDescription.
  ///
  /// In ca, this message translates to:
  /// **'Incrementa o decrementa la quantitat per veure com canvia el plural.'**
  String get cartDescription;

  /// Text que mostra quants productes hi ha al carret.
  ///
  /// In ca, this message translates to:
  /// **'{count, plural, =0{No hi ha productes al carret} =1{Hi ha 1 producte al carret} other{Hi ha {count} productes al carret}}'**
  String productsCount(int count);

  /// No description provided for @decrease.
  ///
  /// In ca, this message translates to:
  /// **'Redueix'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In ca, this message translates to:
  /// **'Afig'**
  String get increase;

  /// No description provided for @unitPrice.
  ///
  /// In ca, this message translates to:
  /// **'Preu unitari'**
  String get unitPrice;

  /// No description provided for @totalPrice.
  ///
  /// In ca, this message translates to:
  /// **'Total'**
  String get totalPrice;

  /// No description provided for @today.
  ///
  /// In ca, this message translates to:
  /// **'Data de la comanda'**
  String get today;

  /// No description provided for @flutterTextsHeading.
  ///
  /// In ca, this message translates to:
  /// **'Textos interns de Flutter'**
  String get flutterTextsHeading;

  /// No description provided for @flutterTextsDescription.
  ///
  /// In ca, this message translates to:
  /// **'Aquests textos venen de MaterialLocalizations, no dels nostres fitxers ARB.'**
  String get flutterTextsDescription;

  /// No description provided for @okLabel.
  ///
  /// In ca, this message translates to:
  /// **'Etiqueta OK'**
  String get okLabel;

  /// No description provided for @cancelLabel.
  ///
  /// In ca, this message translates to:
  /// **'Etiqueta de cancel·lació'**
  String get cancelLabel;

  /// No description provided for @openDatePicker.
  ///
  /// In ca, this message translates to:
  /// **'Obri el selector de data'**
  String get openDatePicker;

  /// No description provided for @selectedDate.
  ///
  /// In ca, this message translates to:
  /// **'Data seleccionada'**
  String get selectedDate;

  /// No description provided for @noDateSelected.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha seleccionat cap data'**
  String get noDateSelected;

  /// No description provided for @reset.
  ///
  /// In ca, this message translates to:
  /// **'Reinicia'**
  String get reset;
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
      <String>['ca', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
