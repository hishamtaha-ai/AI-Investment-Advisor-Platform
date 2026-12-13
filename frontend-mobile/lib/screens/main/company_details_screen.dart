import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import 'home_screen.dart';
import 'portfolio_screen.dart';
import 'explore_screen.dart';
import 'profile_screen.dart';

const _green = Color(0xFF2E7D5B);
const _greenLight = Color(0xFFEAF5EE);
const _red = Color(0xFFC94A4A);
const _mint = Color(0xFFE6F4F1);

class CompanyDetailsScreen extends StatefulWidget {
  const CompanyDetailsScreen({
    super.key,
    required this.ticker,
    required this.fullName,
    required this.price,
    required this.change,
    required this.up,
  });

  final String ticker;
  final String fullName;
  final String price;
  final String change;
  final bool up;

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  String _range = '1M';

  static const _points = {
    '1M': [0.74, 0.66, 0.71, 0.46, 0.51, 0.26, 0.14],
    '3M': [0.70, 0.62, 0.68, 0.55, 0.42, 0.34, 0.20],
    '1Y': [0.80, 0.72, 0.60, 0.66, 0.48, 0.38, 0.18],
  };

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
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: NazraColors.input,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: NazraColors.dark,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      'NAZRA',
                      style: GoogleFonts.newsreader(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 4.8,
                        color: NazraColors.teal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Header: company name + price.
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.ticker,
                          style: GoogleFonts.newsreader(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: NazraColors.dark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.fullName,
                          style: GoogleFonts.instrumentSans(
                            fontSize: 14,
                            color: NazraColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        widget.price,
                        style: GoogleFonts.instrumentSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: NazraColors.dark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.change,
                        style: GoogleFonts.instrumentSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: widget.up ? _green : _red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Price section: range chips + line chart.
              _sectionLabel('Price'),
              Row(
                children: [
                  _rangeChip('1M'),
                  const SizedBox(width: 8),
                  _rangeChip('3M'),
                  const SizedBox(width: 8),
                  _rangeChip('1Y'),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 140,
                width: double.infinity,
                child: CustomPaint(
                  painter: _LineChartPainter(
                    color: NazraColors.teal,
                    points: _points[_range]!,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Key indicators card.
              _sectionLabel('Key indicators'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: NazraColors.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _indicator('P/E', '6.8')),
                        Expanded(child: _indicator('P/B', '1.9')),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _indicator('ROE', '31.2%')),
                        Expanded(child: _indicator('Dividend yield', '3.1%')),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // AI verdict card.
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Company Analysis screen coming in Week 13'),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _mint,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'AI verdict',
                            style: GoogleFonts.instrumentSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: NazraColors.dark,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _green,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Positive',
                              style: GoogleFonts.instrumentSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'See strengths, weaknesses and risks →',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 14,
                          color: NazraColors.teal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // News card.
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('News screen coming in Week 14')),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: NazraColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.ticker} reports stronger Q3 results',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: NazraColors.dark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Banking · 25 minutes ago',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 13,
                          color: NazraColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Add to watchlist button.
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '${widget.ticker} added to your watchlist'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: NazraColors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Add to watchlist',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom navigation: Explore is active (this screen opens from
      // Explore). Tapping a tab opens its screen.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ExploreScreen()),
            );
          } else if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const PortfolioScreen()),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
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
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  // Section label row: small muted title + divider line.
  static Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            text,
            style: GoogleFonts.instrumentSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: NazraColors.muted,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Divider(color: NazraColors.border, height: 1),
          ),
        ],
      ),
    );
  }

  // One range chip (1M / 3M / 1Y): teal when selected.
  Widget _rangeChip(String label) {
    final selected = _range == label;
    return GestureDetector(
      onTap: () => setState(() => _range = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? NazraColors.teal : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? NazraColors.teal : NazraColors.border,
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
      ),
    );
  }

  // One key indicator: label + value.
  static Widget _indicator(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.instrumentSans(
            fontSize: 13,
            color: NazraColors.muted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.instrumentSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: NazraColors.dark,
          ),
        ),
      ],
    );
  }
}

// Line chart: a simple line through the given height fractions.
class _LineChartPainter extends CustomPainter {
  const _LineChartPainter({required this.color, required this.points});
  final Color color;
  final List<double> points;

  @override
  void paint(Canvas canvas, Size size) {
    final offsets = <Offset>[
      for (var i = 0; i < points.length; i++)
        Offset(
          size.width * i / (points.length - 1),
          size.height * points[i],
        ),
    ];
    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (final point in offsets.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.points != points;
}
