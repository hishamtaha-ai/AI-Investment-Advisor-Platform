// Split from main.dart (NEXUS mobile app).
// Profile screen — Week 12 (built by Kotyy on 2026-12-06 from the final
// design). The Profile tab opens this screen. Editing the picture and the
// name happens in the Settings Hub top card, not here.
// Theme file is nazra_colors.dart / NazraColors (Maria renamed it).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/settings_row.dart';
import '../settings/settings_hub_screen.dart';
import '../settings/settings_notifications_screen.dart';
import '../auth/login_screen.dart';
import 'home_screen.dart';
import 'portfolio_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                'Profile',
                style: GoogleFonts.newsreader(
                  fontSize: 34,
                  height: 1.12,
                  color: NazraColors.dark,
                ),
              ),
              const SizedBox(height: 16),

              // Profile card.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4F1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Maria',
                      style: GoogleFonts.newsreader(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.dark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Cairo · Africa/Cairo',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 14,
                        color: NazraColors.gray,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: NazraColors.border, height: 1),
                    const SizedBox(height: 12),
                    Text(
                      'Investment goals',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.muted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Long-term growth',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.dark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: NazraColors.border, height: 1),
                    const SizedBox(height: 12),
                    Text(
                      'Risk preference',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.muted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Moderate',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.dark,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Settings row.
              SettingsRow(
                icon: Icons.settings_outlined,
                title: 'Settings',
                subtitle: 'Theme, language, security',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsHubScreen(),
                    ),
                  );
                },
              ),
              // Notifications row.
              SettingsRow(
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                subtitle: 'Alerts and reminders',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const SettingsNotificationsScreen(),
                    ),
                  );
                },
              ),
              // Help row (Help screen comes in Week 14).
              SettingsRow(
                icon: Icons.help_outline,
                title: 'Help',
                subtitle: 'FAQ and support',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Help screen coming soon')),
                  );
                },
              ),
              // Logout row.
              SettingsRow(
                icon: Icons.logout_outlined,
                title: 'Logout',
                subtitle: 'Sign out of your account',
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
      // Bottom navigation: Profile is active. Tapping a tab opens its
      // screen (pushReplacement so the back button does not stack tabs).
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        onTap: (index) {
          if (index == 4) return; // already on Profile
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
}
