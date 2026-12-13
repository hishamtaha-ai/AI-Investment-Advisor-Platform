
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'explore_screen.dart';

const _mint = Color(0xFFE6F4F1);
const _green = Color(0xFF2E7D5B);
const _greenLight = Color(0xFFEAF5EE);
const _red = Color(0xFFC94A4A);

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 44,
                child: Center(
                  child: Text(
                    'NAZRA',
                    style: GoogleFonts.newsreader(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4.8,
                      color: NazraColors.teal,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Chips: Overview (selected) — Holdings — Analytics.
              Row(
                children: [
                  _chip('Overview', selected: true),
                  const SizedBox(width: 8),
                  _chip('Holdings'),
                  const SizedBox(width: 8),
                  _chip('Analytics'),
                ],
              ),
              const SizedBox(height: 16),

              // Total value card.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _mint,
                  border: Border.all(color: _mint),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total value',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.gray,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'EGP 1,284,600',
                      style: GoogleFonts.newsreader(
                        fontSize: 30,
                        height: 1.1,
                        color: NazraColors.dark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '+EGP 18,240 today',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _green,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 72,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _AreaChartPainter(color: NazraColors.teal),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Holdings section.
              _sectionLabel('Holdings'),
              _holdingRow(
                ticker: 'COMI',
                shares: '1,200 shares',
                value: '101,040',
                change: '+1.8%',
                up: true,
                onTap: () {},
              ),
              _holdingRow(
                ticker: 'ETEL',
                shares: '3,000 shares',
                value: '109,650',
                change: '−0.6%',
                up: false,
                onTap: () {},
              ),
              _holdingRow(
                ticker: 'SWDY',
                shares: '1,500 shares',
                value: '111,900',
                change: '+2.9%',
                up: true,
                onTap: () {},
                last: true,
              ),
              const SizedBox(height: 20),

              // AI recommendations card.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: NazraColors.border),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'AI recommendations',
                          style: GoogleFonts.instrumentSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: NazraColors.dark,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _greenLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '2 new',
                            style: GoogleFonts.instrumentSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rebalance banking exposure · Review ETEL',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // View analytics link (Portfolio Analytics screen postponed).
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Portfolio Analytics coming soon')),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'View analytics',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.teal,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: NazraColors.teal,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom navigation: Portfolio is active. Tapping a tab opens its
      // screen (pushReplacement so the back button does not stack tabs).
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 1) return; // already on Portfolio
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (_) => const ProfileScreen()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ExploreScreen()),
            );
          }
          // TODO: AI (index 3) — screen not built yet.
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: NazraColors.teal,
        unselectedItemColor: NazraColors.muted,
        selectedLabelStyle: GoogleFonts.instrumentSans(fontSize: 12),
        unselectedLabelStyle: GoogleFonts.instrumentSans(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart_outline), label: 'Portfolio'),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy_outlined), label: 'AI'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  // 40px chip, radius 20px. Selected: teal bg, white text.
  static Widget _chip(String label, {bool selected = false}) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? NazraColors.teal : NazraColors.input,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? NazraColors.teal : NazraColors.chipBorder,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.instrumentSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : NazraColors.dark,
        ),
      ),
    );
  }


  // Section label row: small muted title + divider line.
  static Widget _sectionLabel(String title) {
    return Row(
      children: [
        Text(
          title,
          style: GoogleFonts.instrumentSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: NazraColors.muted,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Divider(color: NazraColors.border, height: 1),
        ),
      ],
    );
  }

  // One holding row: ticker + shares on the left, value + change on the
  // right. Green = up, red = down.
  static Widget _holdingRow({
    required String ticker,
    required String shares,
    required String value,
    required String change,
    required bool up,
    required VoidCallback onTap,
    bool last = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      height: 56,
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(bottom: BorderSide(color: NazraColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticker,
                  style: GoogleFonts.instrumentSans(
                    fontWeight: FontWeight.w600,
                    color: NazraColors.dark,
                  ),
                ),
                Text(
                  shares,
                  style: GoogleFonts.instrumentSans(
                    fontSize: 12,
                    color: NazraColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
              ),
              Text(
                change,
                style: GoogleFonts.instrumentSans(
                  color: up ? _green : _red,
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

// Area chart: line + light fill under it (portfolio value movement).
class _AreaChartPainter extends CustomPainter {
  const _AreaChartPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[
      Offset(0, size.height * 0.74),
      Offset(size.width / 6, size.height * 0.66),
      Offset(size.width / 3, size.height * 0.71),
      Offset(size.width / 2, size.height * 0.46),
      Offset(size.width * 2 / 3, size.height * 0.51),
      Offset(size.width * 5 / 6, size.height * 0.26),
      Offset(size.width, size.height * 0.14),
    ];
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      linePath.lineTo(point.dx, point.dy);
    }
    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..color = color.withValues(alpha: 0.12)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      linePath,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _AreaChartPainter oldDelegate) =>
      oldDelegate.color != color;
}
