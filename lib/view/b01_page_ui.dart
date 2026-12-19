import 'package:flutter/material.dart';
import 'package:flutter_landing_app/view/b02_page_ui.dart';
import 'package:flutter_landing_app/view/b03_page_ui.dart';

class B01PageUI extends StatefulWidget {
  const B01PageUI({super.key});

  @override
  State<B01PageUI> createState() => _B01PageUIState();
}

class _B01PageUIState extends State<B01PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            // กดย้อนกลับไปยังหน้า HomeUI
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF1F41BB),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ==========================================
              // ตำแหน่งรูปภาพ: assets/images/b01_job.png
              // (รูปคนนั่งเก้าอี้ถือโน้ตบุ๊ก)
              // ==========================================
              Image.asset(
                'assets/images/b01_job.png',
                height: 320,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 320,
                  width: double.infinity,
                  color: Colors.grey[100],
                  child: const Center(
                    child: Text(
                      'ใส่รูป b01_job.png ที่นี่\n(assets/images/b01_job.png)',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

              Column(
                children: [
                  const Text(
                    'Discover Your\nDream Job here',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F41BB),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Explore all the existing job roles based on your\ninterest and study major',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              // ปุ่ม Login และ Register ด้านล่าง
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            // เปิดหน้า B02PageUI แบบย้อนกลับได้
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const B02PageUI(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1F41BB),
                            elevation: 5,
                            shadowColor:
                                const Color(0xFF1F41BB).withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SizedBox(
                        height: 55,
                        child: TextButton(
                          onPressed: () {
                            // เปิดหน้า B03PageUI แบบย้อนกลับได้
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const B03PageUI(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Register',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}