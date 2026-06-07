import 'package:exemple_i18n/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp(locale: _localeFromEnvironment()));
}

// Permet provar l'app en diferents idiomes sense canviar la configuracio del
// sistema: flutter run --dart-define=APP_LOCALE=ca
Locale? _localeFromEnvironment() {
  const localeCode = String.fromEnvironment('APP_LOCALE');

  return switch (localeCode.toLowerCase()) {
    'ca' => const Locale('ca'),
    'es' => const Locale('es'),
    'en' => const Locale('en'),
    _ => null,
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.locale});

  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // El titol tambe pot vindre dels fitxers ARB. Usem onGenerateTitle
      // perque el context ja te disponible la configuracio de localitzacio.
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,

      // Si locale es null, Flutter tria automaticament l'idioma segons el
      // sistema i la llista de supportedLocales.
      locale: locale,

      // Els delegates saben carregar els textos de l'app i els textos interns
      // de Flutter per al Locale actual.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const CartCounterScreen(),
    );
  }
}

class CartCounterScreen extends StatefulWidget {
  const CartCounterScreen({super.key});

  @override
  State<CartCounterScreen> createState() => _CartCounterScreenState();
}

class _CartCounterScreenState extends State<CartCounterScreen> {
  static const double _unitPrice = 3.75;

  int _count = 0;
  DateTime? _selectedDate;

  void _increase() {
    setState(() {
      _count++;
    });
  }

  void _decrease() {
    if (_count == 0) {
      return;
    }

    setState(() {
      _count--;
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _selectedDate = null;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    // showDatePicker utilitza les localitzacions de Flutter. Per aixo els
    // botons, mesos i textos interns canvien segons l'idioma actiu.
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
    );

    if (selectedDate == null) {
      return;
    }

    setState(() {
      _selectedDate = selectedDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    // AppLocalizations conte els textos que hem definit als fitxers ARB.
    final l10n = AppLocalizations.of(context)!;

    // MaterialLocalizations conte textos i formats interns dels widgets de
    // Flutter, com les etiquetes OK/Cancel o el format decimal.
    final materialL10n = MaterialLocalizations.of(context);

    // Recuperem el Locale real que Flutter ha triat per passar-lo a intl.
    final locale = Localizations.localeOf(context).toLanguageTag();

    final currencyFormatter = NumberFormat.currency(
      locale: locale,
      symbol: '€',
    );

    // yMMMMd mostra any, nom complet del mes i dia, ordenats segons el locale.
    final dateFormatter = DateFormat.yMMMMd(locale);
    final total = _count * _unitPrice;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.screenTitle),
        actions: [
          IconButton(
            onPressed: _reset,
            tooltip: l10n.reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.cartHeading,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(l10n.cartDescription),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    // productsCount(count) es genera a partir de la regla de
                    // pluralitzacio definida als fitxers ARB.
                    l10n.productsCount(_count),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: _decrease,
                        icon: const Icon(Icons.remove),
                        label: Text(l10n.decrease),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          // formatDecimal tambe ve de MaterialLocalizations.
                          // Pot canviar separadors o digits segons l'idioma.
                          materialL10n.formatDecimal(_count),
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: _increase,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.increase),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _SummaryRow(
                    label: l10n.unitPrice,
                    value: currencyFormatter.format(_unitPrice),
                  ),
                  _SummaryRow(
                    label: l10n.totalPrice,
                    value: currencyFormatter.format(total),
                  ),
                  _SummaryRow(
                    label: l10n.today,
                    value: dateFormatter.format(DateTime.now()),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.flutterTextsHeading,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.flutterTextsDescription),
                  const SizedBox(height: 16),
                  _SummaryRow(
                    label: l10n.okLabel,
                    // Aquests textos no venen dels nostres ARB, sino de les
                    // localitzacions internes de Flutter.
                    value: materialL10n.okButtonLabel,
                  ),
                  _SummaryRow(
                    label: l10n.cancelLabel,
                    value: materialL10n.cancelButtonLabel,
                  ),
                  _SummaryRow(
                    label: l10n.selectedDate,
                    value: _selectedDate == null
                        ? l10n.noDateSelected
                        : dateFormatter.format(_selectedDate!),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.tonalIcon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month),
                    label: Text(l10n.openDatePicker),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(value, textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}
