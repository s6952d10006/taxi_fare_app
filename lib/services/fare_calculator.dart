/// คำนวณค่าโดยสารแท็กซี่มิเตอร์ (คิดแบบขั้นบันได)
class FareCalculator {
  FareCalculator._();

  /// กิโลเมตรแรก (เหมาจ่าย)
  static const double startFare = 35.0;

  /// รถติด คิดนาทีละ (บาท)
  static const double trafficPerMinute = 3.0;

  /// อัตราต่อกิโลเมตร ตามช่วงระยะทาง (หลังกิโลเมตรแรก)
  static const List<_Tier> _tiers = [
    _Tier(from: 1, to: 10, rate: 6.50), // กม. ที่ 2-10
    _Tier(from: 10, to: 20, rate: 7.00), // กม. ที่ 10-20
    _Tier(from: 20, to: 40, rate: 8.00), // กม. ที่ 20-40
    _Tier(from: 40, to: 60, rate: 8.50), // กม. ที่ 40-60
    _Tier(from: 60, to: 80, rate: 9.00), // กม. ที่ 60-80
    _Tier(from: 80, to: double.infinity, rate: 10.50), // เกิน 80 กม.
  ];

  static double calculate({
    required double distanceKm,
    required double trafficMinutes,
  }) {
    double total = startFare;

    for (final tier in _tiers) {
      if (distanceKm <= tier.from) break;
      final upper = distanceKm < tier.to ? distanceKm : tier.to;
      total += (upper - tier.from) * tier.rate;
    }

    total += trafficMinutes * trafficPerMinute;
    return total;
  }
}

class _Tier {
  const _Tier({required this.from, required this.to, required this.rate});

  final double from;
  final double to;
  final double rate;
}