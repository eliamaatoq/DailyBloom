import 'package:flutter/material.dart';

class AppTheme {
// =========================
// LIGHT COLORS
// =========================

static const Color lightBackground =
Color(0xffEEF8EE);

static const Color lightPrimary =
Color(0xff43A047);

static const Color lightDarkGreen =
Color(0xff1B5E20);

static const Color lightCard =
Colors.white;

// =========================
// DARK COLORS
// =========================

static const Color darkBackground =
Color(0xff121212);

static const Color darkSurface =
Color(0xff1E1E1E);

static const Color darkPrimary =
Color(0xff66BB6A);

static const Color darkCard =
Color(0xff2A2A2A);

// =========================
// LIGHT THEME
// =========================

static ThemeData lightTheme =
ThemeData(
useMaterial3: true,

brightness: Brightness.light,

scaffoldBackgroundColor:
lightBackground,

colorScheme: ColorScheme.fromSeed(
seedColor: lightPrimary,
brightness: Brightness.light,
),

appBarTheme: const AppBarTheme(
centerTitle: true,
elevation: 0,
backgroundColor: Colors.transparent,
foregroundColor: lightDarkGreen,
),

floatingActionButtonTheme:
const FloatingActionButtonThemeData(
backgroundColor: lightPrimary,
foregroundColor: Colors.white,
),
cardTheme: CardThemeData(
color: lightCard,
elevation: 8,
shadowColor: Colors.black12,
margin: const EdgeInsets.symmetric(
horizontal: 16,
vertical: 8,
),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(24),
),
),

elevatedButtonTheme:
ElevatedButtonThemeData(
style: ElevatedButton.styleFrom(
backgroundColor: lightPrimary,
foregroundColor: Colors.white,
elevation: 0,
minimumSize: const Size(
double.infinity,
55,
),
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(18),
),
),
),

filledButtonTheme:
FilledButtonThemeData(
style: FilledButton.styleFrom(
backgroundColor: lightPrimary,
foregroundColor: Colors.white,
minimumSize: const Size(
double.infinity,
55,
),
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(18),
),
),
),

progressIndicatorTheme:
const ProgressIndicatorThemeData(
color: lightPrimary,
linearTrackColor:
Color(0xffD7EFD8),
),

sliderTheme: SliderThemeData(
activeTrackColor: lightPrimary,
inactiveTrackColor:
Colors.green.shade200,
thumbColor: lightDarkGreen,
overlayColor:
lightPrimary.withOpacity(.15),
trackHeight: 7,
thumbShape:
const RoundSliderThumbShape(
enabledThumbRadius: 10,
),
),

inputDecorationTheme:
InputDecorationTheme(
filled: true,
fillColor: Colors.white,
contentPadding:
const EdgeInsets.symmetric(
horizontal: 20,
vertical: 18,
),
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(18),
),
enabledBorder: OutlineInputBorder(
borderRadius:
BorderRadius.circular(18),
borderSide: BorderSide(
color: Colors.green.shade200,
),
),
focusedBorder: OutlineInputBorder(
borderRadius:
BorderRadius.circular(18),
borderSide:
const BorderSide(
color: lightPrimary,
width: 2,
),
),
),

textTheme: const TextTheme(
headlineLarge: TextStyle(
fontSize: 34,
fontWeight: FontWeight.bold,
color: lightDarkGreen,
),

headlineMedium: TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: lightDarkGreen,
),

titleLarge: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),

bodyLarge: TextStyle(
fontSize: 17,
),

bodyMedium: TextStyle(
fontSize: 15,
),
),
);
// =========================
// DARK THEME
// =========================

static ThemeData darkTheme =
ThemeData(
useMaterial3: true,

brightness: Brightness.dark,

scaffoldBackgroundColor:
darkBackground,

colorScheme: ColorScheme.fromSeed(
seedColor: darkPrimary,
brightness: Brightness.dark,
),

appBarTheme: const AppBarTheme(
centerTitle: true,
elevation: 0,
backgroundColor: Colors.transparent,
foregroundColor: Colors.white,
),

floatingActionButtonTheme:
const FloatingActionButtonThemeData(
backgroundColor: darkPrimary,
foregroundColor: Colors.white,
),

cardTheme: CardThemeData(
color: darkCard,
elevation: 8,
shadowColor: Colors.black54,
margin: const EdgeInsets.symmetric(
horizontal: 16,
vertical: 8,
),
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(24),
),
),

elevatedButtonTheme:
ElevatedButtonThemeData(
style: ElevatedButton.styleFrom(
backgroundColor: darkPrimary,
foregroundColor: Colors.white,
elevation: 0,
minimumSize: const Size(
double.infinity,
55,
),
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(18),
),
),
),

filledButtonTheme:
FilledButtonThemeData(
style: FilledButton.styleFrom(
backgroundColor: darkPrimary,
foregroundColor: Colors.white,
minimumSize: const Size(
double.infinity,
55,
),
shape: RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(18),
),
),
),

progressIndicatorTheme:
const ProgressIndicatorThemeData(
color: darkPrimary,
linearTrackColor:
Color(0xff303030),
),

sliderTheme: SliderThemeData(
activeTrackColor: darkPrimary,
inactiveTrackColor:
Colors.grey.shade700,
thumbColor: darkPrimary,
overlayColor:
darkPrimary.withOpacity(.15),
trackHeight: 7,
thumbShape:
const RoundSliderThumbShape(
enabledThumbRadius: 10,
),
),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: darkSurface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 18,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(
        color: Colors.grey.shade700,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: darkPrimary,
        width: 2,
      ),
    ),
    labelStyle: const TextStyle(
      color: Colors.white70,
    ),
    hintStyle: const TextStyle(
      color: Colors.white54,
    ),
  ),

  dialogTheme: DialogThemeData(
    backgroundColor: darkSurface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
  ),

  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: darkSurface,
  ),

  dividerColor: Colors.grey.shade700,

  iconTheme: const IconThemeData(
    color: Colors.white,
  ),

  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),

    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),

    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),

    bodyLarge: TextStyle(
      fontSize: 17,
      color: Colors.white,
    ),

    bodyMedium: TextStyle(
      fontSize: 15,
      color: Colors.white70,
    ),

    labelLarge: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
);
}