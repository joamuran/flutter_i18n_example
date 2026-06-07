// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Exemple d\'internacionalització';

  @override
  String get screenTitle => 'Carret localitzat';

  @override
  String get cartHeading => 'Productes del carret';

  @override
  String get cartDescription =>
      'Incrementa o decrementa la quantitat per veure com canvia el plural.';

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hi ha $count productes al carret',
      one: 'Hi ha 1 producte al carret',
      zero: 'No hi ha productes al carret',
    );
    return '$_temp0';
  }

  @override
  String get decrease => 'Redueix';

  @override
  String get increase => 'Afig';

  @override
  String get unitPrice => 'Preu unitari';

  @override
  String get totalPrice => 'Total';

  @override
  String get today => 'Data de la comanda';

  @override
  String get flutterTextsHeading => 'Textos interns de Flutter';

  @override
  String get flutterTextsDescription =>
      'Aquests textos venen de MaterialLocalizations, no dels nostres fitxers ARB.';

  @override
  String get okLabel => 'Etiqueta OK';

  @override
  String get cancelLabel => 'Etiqueta de cancel·lació';

  @override
  String get openDatePicker => 'Obri el selector de data';

  @override
  String get selectedDate => 'Data seleccionada';

  @override
  String get noDateSelected => 'No s\'ha seleccionat cap data';

  @override
  String get reset => 'Reinicia';
}
