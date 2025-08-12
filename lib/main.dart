import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'mt_home_page.dart';
import 'mt_theme_data.dart';

//Lock screen orientation on Android devices
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(const MyApp());
  });
}

/// This Widget is the main application widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //Use custom Match Tracker theme (from the file mt_theme_data.dart) to accommodate
      //users who select dark mode on their devices as well as to ensure consistency across
      //the app and reduce the code needed to define the appearance of each element.

      theme: MtThemeData.light,
      darkTheme: MtThemeData.dark,

      home: MatchTrackerHomePage(),
    );
  }
}
