# Exemple d'internacionalització

Aquest projecte mostra una aplicació Flutter senzilla amb internacionalització real. Parteix de l'exemple clàssic del comptador, però el converteix en un comptador de productes del carret.

L'aplicació permet:

- incrementar i decrementar la quantitat de productes;
- mostrar un text pluralitzat segons la quantitat;
- formatar dates amb `DateFormat.yMMMMd`;
- formatar imports amb `NumberFormat.currency`;
- usar textos propis traduïts amb fitxers `.arb`;
- mostrar textos interns de Flutter amb `MaterialLocalizations`;
- obrir un `showDatePicker` localitzat.

## Fitxers principals

- `lib/main.dart`: aplicació principal.
- `lib/l10n/app_ca.arb`: textos en valencià i fitxer plantilla de l'exemple.
- `lib/l10n/app_es.arb`: textos en castellà.
- `lib/l10n/app_en.arb`: textos en anglés.
- `l10n.yaml`: configuració de generació de localitzacions.

## Executar l'aplicació

Des de la carpeta del projecte:

```bash
flutter pub get
flutter run
```

Per defecte, Flutter usarà l'idioma configurat al sistema si està suportat per l'app.

## Forçar un idioma sense canviar el sistema

L'exemple permet forçar l'idioma amb una variable de compilació `APP_LOCALE`.

Valencià:

```bash
flutter run --dart-define=APP_LOCALE=ca
```

Castellà:

```bash
flutter run --dart-define=APP_LOCALE=es
```

Anglés:

```bash
flutter run --dart-define=APP_LOCALE=en
```

Si no s'indica `APP_LOCALE`, l'aplicació usa el comportament normal de Flutter: detectar l'idioma del sistema i triar el primer idioma compatible.

## Notes sobre `l10n.yaml`

En aquest exemple:

```yaml
arb-dir: lib/l10n
template-arb-file: app_ca.arb
output-localization-file: app_localizations.dart
```

`template-arb-file` indica quin fitxer ARB s'usa com a plantilla. Aquest fitxer defineix les claus, placeholders i metadades que hauran d'aparèixer en la resta de traduccions.

En molts projectes professionals és habitual usar l'anglés com a idioma base, per exemple `app_en.arb`, i després afegir traduccions com `app_ca.arb` o `app_es.arb`. En aquest exemple usem `app_ca.arb` com a plantilla perquè el curs està escrit en valencià.
