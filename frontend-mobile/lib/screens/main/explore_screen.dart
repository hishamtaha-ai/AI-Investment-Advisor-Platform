import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import 'home_screen.dart';
import 'portfolio_screen.dart';
import 'profile_screen.dart';
import 'company_details_screen.dart';

const _green = Color(0xFF2E7D5B);
const _red = Color(0xFFC94A4A);

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';

  // Trending companies: the four companies in the team data
  // (SWDY_El Sewedy Electric, COMI_Commercial Int Bank,
  // ETEL_Telecom Egypt, TMGH_T M G Holding). Prices are mock for now.
  static const _companies = [
    _Company('SWDY', 'El Sewedy Electric', '74.60', '+2.9%', true),
    _Company('COMI', 'Commercial International Bank', '84.20', '+1.8%', true),
    _Company('ETEL', 'Telecom Egypt', '36.55', '−0.6%', false),
    _Company('TMGH', 'Talaat Moustafa Group', '62.40', '+3.1%', true),
  ];

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final shown = q.isEmpty
        ? _companies
        : _companies
            .where((c) =>
                c.ticker.toLowerCase().contains(q) ||
                c.name.toLowerCase().contains(q))
            .toList();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar: NAZRA wordmark, centered.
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

              // Title.
              Text(
                'Explore',
                style: GoogleFonts.newsreader(
                  fontSize: 34,
                  height: 1.12,
                  color: NazraColors.dark,
                ),
              ),
              const SizedBox(height: 16),

              // Search field: filters the list as you type.
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search companies',
                  prefixIcon:
                      const Icon(Icons.search, color: NazraColors.muted),
                  filled: true,
                  fillColor: NazraColors.input,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 20),

              // Trending companies section.
              _sectionLabel('Trending companies'),
              if (shown.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'No companies found',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 15,
                      color: NazraColors.gray,
                    ),
                  ),
                )
              else
                for (var i = 0; i < shown.length; i++)
                  _companyRow(
                    ticker: shown[i].ticker,
                    name: shown[i].name,
                    price: shown[i].price,
                    change: shown[i].change,
                    up: shown[i].up,
                    last: i == shown.length - 1,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CompanyDetailsScreen(
                            ticker: shown[i].ticker,
                            fullName: shown[i].name,
                            price: shown[i].price,
                            change: shown[i].change,
                            up: shown[i].up,
                          ),
                        ),
                      );
                    },
                  ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 2) return; // already on Explore
          if (index == 0) {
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
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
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

  // One company row: ticker + full name on the left, price + change on
  // the right. Tap opens the Company Details screen.
  static Widget _companyRow({
    required String ticker,
    required String name,
    required String price,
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
                  style: GoogleFonts.instrumentSans(
                      fontWeight: FontWeight.w600),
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

// One trending company (mock data).
class _Company {
  const _Company(this.ticker, this.name, this.price, this.change, this.up);
  final String ticker;
  final String name;
  final String price;
  final String change;
  final bool up;
}
