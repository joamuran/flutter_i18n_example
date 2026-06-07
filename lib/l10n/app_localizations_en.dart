// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Internationalization example';

  @override
  String get screenTitle => 'Localized cart';

  @override
  String get cartHeading => 'Cart products';

  @override
  String get cartDescription =>
      'Increase or decrease the quantity to see how the plural changes.';

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'There are $count products in the cart',
      one: 'There is 1 product in the cart',
      zero: 'There are no products in the cart',
    );
    return '$_temp0';
  }

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Add';

  @override
  String get unitPrice => 'Unit price';

  @override
  String get totalPrice => 'Total';

  @override
  String get today => 'Order date';

  @override
  String get flutterTextsHeading => 'Flutter internal texts';

  @override
  String get flutterTextsDescription =>
      'These texts come from MaterialLocalizations, not from our ARB files.';

  @override
  String get okLabel => 'OK label';

  @override
  String get cancelLabel => 'Cancel label';

  @override
  String get openDatePicker => 'Open date picker';

  @override
  String get selectedDate => 'Selected date';

  @override
  String get noDateSelected => 'No date selected';

  @override
  String get reset => 'Reset';
}
