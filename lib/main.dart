import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'splash_screen_ui.dart';

void main() => runApp(const HotlineApp());

class HotlineApp extends StatelessWidget {
  const HotlineApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'สายด่วน THAILAND',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xfff7f7f7),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff1f5b87)),
          textTheme: GoogleFonts.kanitTextTheme(),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Color(0xff171717),
            centerTitle: true,
            elevation: 0,
          ),
        ),
        home: const SplashScreenUI(),
      );
}
