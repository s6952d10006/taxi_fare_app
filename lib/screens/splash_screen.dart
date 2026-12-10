import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_colors.dart';
import '../widgets/taxi_image.dart';
import 'home_screen.dart';

// ===== แก้ไขข้อมูลผู้พัฒนาตรงนี้ =====
const String kDeveloperLabel = 'พัฒนาโดย';
const String kDeveloperInfo = 'S6952D10006 กิตติเชษฐ์ พิริยพัชรรัฐ';
const String kProfileImage = 'assets/images/profile.jpg'; // ใส่รูปโปรไฟล์ของคุณใน assets/images/ แล้วแก้ไข path ให้ตรงกัน
// ====================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // รอ 3 วินาที แล้วไปหน้าคำนวณค่าโดยสาร (แทนที่หน้า Splash)
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ส่วนกลางหน้าจอ: โลโก้ + ชื่อแอป + วงกลมหมุน
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const TaxiImage(width: 280),
                    const SizedBox(height: 56),
                    const Text(
                      'Taxi Fare Calculator',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.splashText,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'คำนวณค่าโดยสารแท็กซี่',
                      style: TextStyle(
                        fontSize: 24,
                        color: AppColors.splashText,
                      ),
                    ),
                    const SizedBox(height: 40),
                    const SizedBox(
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        strokeWidth: 5,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ส่วนล่างหน้าจอ: รูปโปรไฟล์ + ข้อความผู้พัฒนา
            const _DeveloperFooter(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _DeveloperFooter extends StatelessWidget {
  const _DeveloperFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipOval(
          child: Image.asset(
            kProfileImage,
            width: 110,
            height: 110,
            fit: BoxFit.cover,
            // ถ้ายังไม่ได้ใส่รูป จะแสดงไอคอนคนแทน (แอปไม่ error)
            errorBuilder: (_, __, ___) => Container(
              width: 110,
              height: 110,
              color: Colors.grey.shade300,
              child: const Icon(Icons.person, size: 64, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          kDeveloperLabel,
          style: const TextStyle(fontSize: 14, color: Color(0xFF424242)),
        ),
        const SizedBox(height: 2),
        Text(
          kDeveloperInfo,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF424242)),
        ),
      ],
    );
  }
}