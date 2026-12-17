import 'package:flutter/material.dart';
import 'package:wordle_app/app/app_colors.dart';
import 'package:wordle_app/wordle/views/wordle_screen.dart';

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wordle App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: appBackgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: appBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: WordleScreen(),
    );
  }
}
