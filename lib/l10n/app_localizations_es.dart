// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Ejemplo de internacionalización';

  @override
  String get screenTitle => 'Carrito localizado';

  @override
  String get cartHeading => 'Productos del carrito';

  @override
  String get cartDescription =>
      'Incrementa o decrementa la cantidad para ver cómo cambia el plural.';

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count productos en el carrito',
      one: 'Hay 1 producto en el carrito',
      zero: 'No hay productos en el carrito',
    );
    return '$_temp0';
  }

  @override
  String get decrease => 'Reduce';

  @override
  String get increase => 'Añade';

  @override
  String get unitPrice => 'Precio unitario';

  @override
  String get totalPrice => 'Total';

  @override
  String get today => 'Fecha del pedido';

  @override
  String get flutterTextsHeading => 'Textos internos de Flutter';

  @override
  String get flutterTextsDescription =>
      'Estos textos vienen de MaterialLocalizations, no de nuestros ficheros ARB.';

  @override
  String get okLabel => 'Etiqueta OK';

  @override
  String get cancelLabel => 'Etiqueta de cancelación';

  @override
  String get openDatePicker => 'Abre el selector de fecha';

  @override
  String get selectedDate => 'Fecha seleccionada';

  @override
  String get noDateSelected => 'No se ha seleccionado ninguna fecha';

  @override
  String get reset => 'Reinicia';
}
