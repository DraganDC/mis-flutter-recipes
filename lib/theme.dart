import 'package:material_ui/material_ui.dart';

const pine = Color(0xff1a654f);
const ink = Color(0xff192e27);
const muted = Color(0xff586a63);
const paper = Color(0xfff8f9f6);
const line = Color(0xffe3e8e2);
const mint = Color(0xffe0f0e7);
const cardShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(20)),
  side: BorderSide(color: line),
);
const heading = TextStyle(
  color: ink,
  fontWeight: FontWeight.w700,
  fontSize: 22,
  letterSpacing: -0.6,
);

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: pine).copyWith(
    primary: pine,
    onPrimary: Colors.white,
    surface: paper,
    onSurface: ink,
  ),
  scaffoldBackgroundColor: paper,
  appBarTheme: const AppBarThemeData(
    centerTitle: false,
    backgroundColor: paper,
    foregroundColor: ink,
    toolbarHeight: 68,
    titleSpacing: 20,
    scrolledUnderElevation: 0,
    titleTextStyle: heading,
  ),
  dividerTheme: const DividerThemeData(thickness: 1, space: 1, color: line),
  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: Colors.white,
    prefixIconColor: muted,
    hintStyle: const TextStyle(color: muted, fontSize: 16),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: line),
    ),
  ),
);
