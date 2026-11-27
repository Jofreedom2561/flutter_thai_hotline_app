import 'package:flutter/material.dart';

class AboutUI extends StatelessWidget {
  const AboutUI({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xffd9d9d9),
          foregroundColor: Colors.black,
          toolbarHeight: 50,
          centerTitle: true,
          title: const Text(
            'สายด่วน THAILAND',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        body: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(height: 23),
                    const Text(
                      'ผู้จัดทำ',
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 26),
                    Container(
                      width: 84,
                      height: 84,
                      color: const Color(0xffeeeeee),
                      alignment: Alignment.center,
                      child: const Icon(Icons.image_outlined, size: 19, color: Color(0xff222222)),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'มหาวิทยาลัยเอเชียอาคเนย์',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 46),
                    const Icon(
                      Icons.account_circle_outlined,
                      size: 112,
                      color: Color(0xffaeb2b7),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'รหัสนักศึกษา\n'
                      'ชื่อ-สกุลนักศึกษา\n'
                      'อีเมลนักศึกษา\n'
                      'ชื่อสาขาวิชา\n'
                      'ชื่อคณะ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 2.15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight > 0 ? 28 : 0),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
