import 'package:flutter/material.dart';
import 'package:steel_challenge_match_tracker/constants.dart';

//Custom Match Tracker theme to save time and reduce code while maintaining
//a consistent look across the app.
class MtThemeData {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      backgroundColor: Constants.mtGreen,
      elevation: 10,
      foregroundColor: Colors.white,
      shadowColor: Constants.mtGreen,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 8,
      shadowColor: Constants.mtGreen,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        shape: const StadiumBorder(),
        elevation: 10,
        backgroundColor: Colors.white,
        foregroundColor: Constants.mtGreen,
        shadowColor: Constants.mtGreen,
        side: const BorderSide(
          width: 2,
          color: Constants.mtGreen,
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20.0),
        ),
        side: BorderSide(
          color: Constants.mtGreen,
        ),
      ),
      elevation: 20,
      shadowColor: Constants.mtGreen,
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Constants.mtGreen,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Constants.mtGreen,
      contentTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 16,
        // fontWeight: FontWeight.bold,
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      elevation: 20,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      shadowColor: Constants.mtGreen,
    ),
  );

  /////////////Dark Theme///////////////////

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      backgroundColor: Constants.mtGreen,
      elevation: 5,
      foregroundColor: Colors.white,
      shadowColor: Colors.grey[500],
    ),
    cardTheme: CardThemeData(
      color: Constants.mtGreen,
      elevation: 4,
      shadowColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        shape: const StadiumBorder(),
        elevation: 5,
        backgroundColor: Constants.mtGreen,
        foregroundColor: Colors.white,
        shadowColor: Colors.grey[500],
        side: const BorderSide(
          width: 2,
          color: Colors.white,
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20.0),
        ),
        side: BorderSide(
          color: Colors.white,
        ),
      ),
      elevation: 8,
      shadowColor: Colors.grey.shade100,
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.greenAccent,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Constants.mtGreen,
      contentTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      elevation: 20,
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      shadowColor: Colors.grey[100],
    ),
  );
}
