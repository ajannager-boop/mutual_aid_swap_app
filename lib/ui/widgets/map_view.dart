import 'package:flutter/material.dart';
import '../../core/models/request_model.dart';
import '../../core/theme/app_theme.dart';
import 'category_style.dart';

/// CustomPaint ile çizilen stilize harita + konum pinleri.
class MapPreview extends StatelessWidget {
  final List<RequestModel> requests;
  final ValueChanged<RequestModel> onTapRequest;
  final double? currentLat;
  final double? currentLng;

  const MapPreview({
    super.key,
    required this.requests,
    required this.onTapRequest,
    this.currentLat,
    this.currentLng,
  });

  static const _positions = [
    Alignment(-0.52, -0.42),
    Alignment(0.42, 0.02),
    Alignment(-0.18, 0.46),
    Alignment(0.58, -0.58),
    Alignment(-0.72, 0.30),
  ];

  Alignment _alignFor(double lat, double lng) {
    final withPos =
        requests.where((r) => r.latitude != null && r.longitude != null).toList();
    if (withPos.isEmpty) return _positions[0];
    final lats = withPos.map((r) => r.latitude!).toList();
    final lngs = withPos.map((r) => r.longitude!).toList();
    if (lats.length == 1 || lngs.length == 1) return _positions[0];
    double minLat = lats.reduce((a, b) => a < b ? a : b);
    double maxLat = lats.reduce((a, b) => a > b ? a : b);
    double minLng = lngs.reduce((a, b) => a < b ? a : b);
    double maxLng = lngs.reduce((a, b) => a > b ? a : b);
    if (maxLat == minLat || maxLng == minLng) return _positions[0];
    double normLat = (lat - minLat) / (maxLat - minLat);
    double normLng = (lng - minLng) / (maxLng - minLng);
    return Alignment(1 - normLat, normLng);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    // Current position (use passed position or seeded demo location)
    final displayLat = currentLat ??
        (requests.isNotEmpty && requests.first.latitude != null
            ? requests.first.latitude!
            : 0.0);
    final displayLng = currentLng ??
        (requests.isNotEmpty && requests.first.longitude != null
            ? requests.first.longitude!
            : 0.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _MapPainter(isDark: isDark)),
          ...List.generate(requests.length, (i) {
            final req = requests[i];
            final style = categoryStyle(req.offerCategory);
            final pos = (req.latitude != null && req.longitude != null)
                ? _alignFor(req.latitude!, req.longitude!)
                : _positions[i % _positions.length];
            return Align(
              alignment: pos,
              child: GestureDetector(
                onTap: () => onTapRequest(req),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: style.gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: style.color.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(style.icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceOf(context),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        req.title,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textOf(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          Positioned(
            left: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceOf(context).withOpacity(0.95),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.my_location_rounded,
                    size: 14,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${displayLat.toStringAsFixed(4)}, ${displayLng.toStringAsFixed(4)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final bool isDark;

  _MapPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..color = isDark ? const Color(0xFF12272B) : const Color(0xFFE3F2EF);
    canvas.drawRect(Offset.zero & size, bg);

    final block = Paint()
      ..color = isDark ? const Color(0xFF173136) : const Color(0xFFCDE9E4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.06,
          size.height * 0.08,
          size.width * 0.30,
          size.height * 0.22,
        ),
        const Radius.circular(14),
      ),
      block,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.60,
          size.height * 0.56,
          size.width * 0.32,
          size.height * 0.26,
        ),
        const Radius.circular(14),
      ),
      block,
    );

    final road = Paint()
      ..color = isDark ? const Color(0xFF234046) : Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final path1 = Path()
      ..moveTo(-10, size.height * 0.42)
      ..cubicTo(
        size.width * 0.30,
        size.height * 0.28,
        size.width * 0.62,
        size.height * 0.64,
        size.width + 10,
        size.height * 0.40,
      );
    canvas.drawPath(path1, road);

    final path2 = Path()
      ..moveTo(size.width * 0.28, -10)
      ..quadraticBezierTo(
        size.width * 0.36,
        size.height * 0.5,
        size.width * 0.22,
        size.height + 10,
      );
    canvas.drawPath(path2, road);

    final dots = Paint()
      ..color = isDark ? const Color(0xFF3B5C63) : const Color(0xFFD7E4E6);
    for (var i = 0; i < 10; i++) {
      canvas.drawCircle(
        Offset(size.width * (0.10 + i * 0.09), size.height * 0.80),
        2,
        dots,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}