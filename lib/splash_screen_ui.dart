import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});
  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeUI()));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                width: 220, height: 220,
                decoration: BoxDecoration(color: const Color(0xffeef3f6), borderRadius: BorderRadius.circular(32)),
                child: const Icon(Icons.support_agent_rounded, size: 116, color: Color(0xff1f5b87)),
              ),
              const SizedBox(height: 30),
              Text('THAI HOTLINE APP\nสายด่วน', textAlign: TextAlign.center,
                  style: GoogleFonts.kanit(fontSize: 27, height: 1.15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 22),
              const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2.5)),
            ]),
          ),
        ),
      );
}
