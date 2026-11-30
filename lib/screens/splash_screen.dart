import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Màn hình 01. Tham chiếu Splash Screen.png (375 x 812).
/// Dùng thanh trạng thái hệ điều hành, không vẽ giờ hoặc biểu tượng pin giả.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final scale = (constraints.maxWidth / 375).clamp(0.0, 1.5).toDouble();
            return Stack(
              fit: StackFit.expand,
              children: [
                const CustomPaint(painter: _SplashBackground()),
                Align(
                  alignment: const Alignment(0, -0.01),
                  child: Semantics(
                    label: 'EventHub',
                    image: true,
                    child: CustomPaint(
                      key: const ValueKey('eventhub-logo'),
                      size: Size(252 * scale, 65 * scale),
                      painter: const _EventHubLogo(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SplashBackground extends CustomPainter {
  const _SplashBackground();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(Colors.white, BlendMode.src);
    final rect = Offset.zero & size;
    void glow(double x, double y, double radius, Color color) {
      final center = Offset(size.width * x, size.height * y);
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [color, color.withAlpha(0)],
          stops: const [0, 1],
        ).createShader(Rect.fromCircle(center: center, radius: size.width * radius));
      canvas.drawRect(rect, paint);
    }
    glow(.68, .035, .42, const Color(0xFFF6E5EB));
    glow(1.03, .78, .53, const Color(0xFFE5E6FA));
    glow(.06, .92, .38, const Color(0xFFF0EAF6));
  }

  @override
  bool shouldRepaint(covariant _SplashBackground oldDelegate) => false;
}

/// Đường viền vector dựng lại từ các vùng màu trên logo của ảnh tham chiếu.
class _EventHubLogo extends CustomPainter {
  const _EventHubLogo();

  static const _blue = [
    '94,37 96,34 98,33 100,33 102,34 105,37 105,39 104,40 95,40 94,39',
    '116,30 116,53 120,53 120,40 121,37 125,34 128,34 131,38 131,53 136,53 136,36 134,32 131,30 125,30 121,33 120,32 120,30',
    '96,30 92,32 89,36 88,39 88,44 89,47 90,49 93,52 95,53 104,53 106,52 110,48 105,47 103,49 100,50 97,49 94,46 93,44 94,43 110,43 110,37 109,35 105,31 103,30',
    '63,30 65,37 69,46 71,53 77,53 79,46 82,38 85,30 80,30 77,39 74,47 71,40 68,30',
    '144,22 144,29 143,30 140,30 140,34 143,34 144,35 144,49 147,53 155,53 156,52 156,50 155,49 151,49 149,47 149,35 150,34 155,34 155,30 150,30 149,29 149,22',
    '27,7 23,8 20,9 12,15 10,19 7,24 6,28 6,35 7,39 9,44 15,51 20,54 26,56 35,56 39,55 43,53 46,51 50,47 53,42 53,40 51,37 46,37 45,39 39,45 35,47 26,47 22,45 17,40 15,36 15,27 17,23 22,18 26,16 35,16 39,18 42,20 46,18 49,16 49,15 41,9 35,8 34,7',
  ];

  static const _cyan = [
    '231,34 234,34 236,35 239,38 239,45 235,49 231,49 229,48 226,43 226,40 227,38',
    '195,30 195,47 197,51 200,53 204,54 206,54 210,52 214,49 215,47 215,30 210,30 210,45 207,49 203,49 200,46 200,30',
    '162,22 162,53 167,53 167,41 169,39 181,39 182,40 182,53 188,53 188,22 182,22 182,34 181,35 169,35 167,33 167,22',
    '222,20 221,21 221,53 226,53 226,51 227,50 230,53 233,54 235,54 239,52 243,49 244,47 245,43 245,39 244,36 243,34 240,31 238,30 231,30 227,32 226,31 226,20',
    '50,16 46,19 41,21 39,23 28,28 25,32 26,35 28,37 31,37 35,35 37,33 44,30 46,28 51,26 53,24 53,21 50,17',
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 252, size.height / 65);
    void draw(List<String> polygons, Color color) {
      final path = Path()..fillType = PathFillType.evenOdd;
      for (final polygon in polygons) {
        final points = polygon.split(' ').map((pair) {
          final xy = pair.split(',');
          return Offset(double.parse(xy[0]), double.parse(xy[1]));
        }).toList();
        path.addPolygon(points, true);
      }
      canvas.drawPath(path, Paint()..color = color);
    }
    draw(_blue, const Color(0xFF5669FF));
    draw(_cyan, const Color(0xFF00E5EE));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _EventHubLogo oldDelegate) => false;
}
