import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../services/fare_calculator.dart';
import '../widgets/labeled_input.dart';
import '../widgets/result_card.dart';
import '../widgets/taxi_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _distanceController = TextEditingController();
  final _trafficController = TextEditingController();
  double _fare = 0.0;

  @override
  void dispose() {
    _distanceController.dispose();
    _trafficController.dispose();
    super.dispose();
  }

  /// ปุ่ม "คำนวณค่าโดยสาร"
  void _calculate() {
    FocusScope.of(context).unfocus();

    final distance = double.tryParse(_distanceController.text.trim());
    final traffic = double.tryParse(_trafficController.text.trim());

    // ไม่ได้กรอก หรือกรอกไม่ถูกต้อง -> แถบแจ้งเตือนสีแดงด้านล่าง
    if (distance == null || traffic == null) {
      _showError('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _fare = FareCalculator.calculate(
        distanceKm: distance,
        trafficMinutes: traffic,
      );
    });
  }

  /// ปุ่ม "ยกเลิก": ล้างช่องกรอกและรีเซ็ตผลลัพธ์เป็น 0.00
  void _cancel() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _distanceController.clear();
    _trafficController.clear();
    setState(() => _fare = 0.0);
  }

  void _showError(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.fixed,
          duration: const Duration(seconds: 3),
          content: Row(
            children: [
              const Icon(Icons.warning_amber_rounded,
                  color: AppColors.primary, size: 36),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Taxi Fare',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(child: TaxiImage(width: 280)),
              const SizedBox(height: 48),
              const Text(
                'คำนวณค่าโดยสารแท็กซี่',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 32),
              LabeledInput(
                label: 'ระยะทาง (กิโลเมตร) 🛣️',
                hint: 'กรุณากรอกระยะทาง',
                controller: _distanceController,
              ),
              const SizedBox(height: 28),
              LabeledInput(
                label: 'เวลารถติด (นาที) ⏰',
                hint: 'กรุณากรอกเวลารถติด',
                controller: _trafficController,
                textInputAction: TextInputAction.done,
                onSubmitted: _calculate,
              ),
              const SizedBox(height: 32),
              _ActionButton(
                label: 'คำนวณค่าโดยสาร',
                color: AppColors.primary,
                onPressed: _calculate,
              ),
              const SizedBox(height: 16),
              _ActionButton(
                label: 'ยกเลิก',
                color: AppColors.cancel,
                onPressed: _cancel,
              ),
              const SizedBox(height: 16),
              ResultCard(fare: _fare),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
