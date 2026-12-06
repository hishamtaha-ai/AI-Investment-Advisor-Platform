// Split from main.dart (NEXUS mobile app).
// Home screen — Week 12. Reviewed and fixed by Kotyy on 2026-12-06:
// the AI draft nested the Market summary inside the AI card, the Favorite
// companies inside the News card, and the Upcoming events row inside the
// FWRY row, and had the wrong CBE date. All fixed below.
// Theme file is nazra_colors.dart / NazraColors (Maria renamed it).
// Maria removed the search field on 2026-12-06 (it ran fine).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import 'portfolio_screen.dart';
import 'profile_screen.dart';

// Local design tokens (not in NazraColors yet): light teal tint + success green.
const _mint = Color(0xFFE6F4F1);
const _green = Color(0xFF2E7D5B);
const _greenLight = Color(0xFFEAF5EE);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              // Top bar: NEXUS wordmark, centered.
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

              // Greeting.
              Text(
                'Good morning, Maria',
                style: GoogleFonts.newsreader(
                  fontSize: 34,
                  height: 1.12,
                  color: NazraColors.dark,
                ),
              ),
              const SizedBox(height: 18),

              // Portfolio summary card.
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
                      'Portfolio summary',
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
                      '+1.44% today',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // AI recommendation card.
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
                          'AI recommendation',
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
                            'Positive',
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
                      'COMI outlook is positive; review your banking weight.',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Market summary section.
              _sectionLabel('Market summary'),
              const SizedBox(height: 10),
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
                          'EGX 30',
                          style: GoogleFonts.instrumentSans(
                            fontSize: 13,
                            color: NazraColors.gray,
                          ),
                        ),
                        Text(
                          '+1.24%',
                          style: GoogleFonts.instrumentSans(
                            fontWeight: FontWeight.w600,
                            color: _green,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '32,450.18',
                      style: GoogleFonts.newsreader(
                        fontSize: 30,
                        color: NazraColors.dark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 56,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _MarketChartPainter(color: NazraColors.teal),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // News section.
              _sectionLabel('News', showSeeAll: true),
              const SizedBox(height: 10),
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
                    Text(
                      'Banking · 25 min ago',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 12,
                        color: NazraColors.muted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Egyptian banks report stronger Q3 net interest margins',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.dark,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Favorite companies section.
              _sectionLabel('Favorite companies', showSeeAll: true),
              _companyRow(
                ticker: 'COMI',
                name: 'Commercial International Bank',
                price: '84.20',
                change: '+1.8%',
                onTap: () {},
              ),
              _companyRow(
                ticker: 'FWRY',
                name: 'Fawry',
                price: '9.12',
                change: '+2.4%',
                onTap: () {},
                last: true,
              ),
              const SizedBox(height: 20),

              // Upcoming events section.
              _sectionLabel('Upcoming events', showSeeAll: true),
              Container(
                height: 64,
                decoration: const BoxDecoration(
                  border:
                      Border(bottom: BorderSide(color: NazraColors.border)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: NazraColors.teal,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CBE rate decision',
                            style: GoogleFonts.instrumentSans(
                              fontWeight: FontWeight.w600,
                              color: NazraColors.dark,
                            ),
                          ),
                          Text(
                            '02/12/2026',
                            style: GoogleFonts.instrumentSans(
                              fontSize: 13,
                              color: NazraColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: NazraColors.muted,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom navigation: Home is active. Tapping a tab opens its screen
      // (pushReplacement so the back button does not stack tabs).
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) return; // already on Home
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (_) => const PortfolioScreen()),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (_) => const ProfileScreen()),
            );
          }
          // TODO: Explore (index 2) and AI (index 3) — screens not built yet.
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


  // Section label row: small muted title + divider line (+ optional See all).
  static Widget _sectionLabel(String title, {bool showSeeAll = false}) {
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
        if (showSeeAll) ...[
          const SizedBox(width: 12),
          Text(
            'See all',
            style: GoogleFonts.instrumentSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: NazraColors.teal,
            ),
          ),
        ],
      ],
    );
  }

  // One company row: ticker + name on the left, price + change on the right.
  static Widget _companyRow({
    required String ticker,
    required String name,
    required String price,
    required String change,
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
                  name,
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
                price,
                style: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
              ),
              Text(
                change,
                style: GoogleFonts.instrumentSans(color: _green),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

class _MarketChartPainter extends CustomPainter {
  const _MarketChartPainter({required this.color});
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
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _MarketChartPainter oldDelegate) =>
      oldDelegate.color != color;
}
