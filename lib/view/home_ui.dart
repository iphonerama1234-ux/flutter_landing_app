import 'package:flutter/material.dart';
import 'package:flutter_landing_app/view/a01_page_ui.dart';
import 'package:flutter_landing_app/view/b01_page_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // สีพื้นหลังม่วงเข้มตามแบบตัวอย่าง
      backgroundColor: const Color(0xFF390050),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ==========================================
                // ตำแหน่งรูปภาพ: assets/images/home_img.png
                // (รูปการ์ตูนคนนั่งทำงานในห้องมืด)
                // ==========================================
                Image.asset(
                  'assets/images/home_img.png',
                  height: 280,
                  fit: BoxFit.contain,
                  // ป้องกัน Error กรณีที่ยังไม่ได้ใส่รูปภาพ
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 280,
                    width: 280,
                    color: Colors.white12,
                    child: const Center(
                      child: Text(
                        'ใส่รูป home_img.png ที่นี่\n(assets/images/home_img.png)',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),

                // ปุ่ม Go to A Page
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // เปิดหน้า A01PageUI แบบย้อนกลับได้
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const A01PageUI(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF89AEE),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Go to A Page',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ปุ่ม Go to B Page
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // เปิดหน้า B01PageUI แบบย้อนกลับได้
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const B01PageUI(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F41BB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Go to B Page',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}