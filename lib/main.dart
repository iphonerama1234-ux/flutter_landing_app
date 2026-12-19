import 'package:flutter/material.dart';
import 'package:flutter_landing_app/view/home_ui.dart';

void main() {
  runApp(const FlutterLandingApp());
}

class FlutterLandingApp extends StatelessWidget {
  const FlutterLandingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Landing App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto', // สามารถเปลี่ยนฟอนต์ได้ที่นี่
      ),
      // จำลองขนาดหน้าจอมือถือไว้ตรงกลางเมื่อเปิดบนหน้าเว็บ/คอมพิวเตอร์
      builder: (context, child) {
        return Container(
          color: const Color(0xFFE5E5E5), // สีพื้นหลังด้านนอกกรอบมือถือ
          alignment: Alignment.center,
          child: ClipRect(
            child: SizedBox(
              width: 430, // บังคับความกว้างขนาดหน้าจอมือถือ
              height: double.infinity,
              child: child,
            ),
          ),
        );
      },
      // กำหนดให้เริ่มต้นที่หน้า HomeUI
      home: const HomeUI(),
    );
  }
}