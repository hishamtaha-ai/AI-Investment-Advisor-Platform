// Split from main.dart (NEXUS mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';
import '../../widgets/nazra_section_divider.dart';
import '../../widgets/settings_row.dart';
import '../../widgets/settings_search_field.dart';
import 'settings_preferences_screen.dart';
import 'settings_region_screen.dart';
import 'settings_appearance_screen.dart';
import 'settings_notifications_screen.dart';
import 'settings_security_screen.dart';
import 'settings_active_sessions_screen.dart';
import 'settings_activity_screen.dart';
import '../main/home_screen.dart';
import '../main/portfolio_screen.dart';
import '../main/profile_screen.dart';
import '../main/explore_screen.dart';

class SettingsHubScreen extends StatefulWidget {
  const SettingsHubScreen({super.key});

  @override
  State<SettingsHubScreen> createState() => _SettingsHubScreenState();
}

class _SettingsHubScreenState extends State<SettingsHubScreen> {
  String _query = '';
  String _displayName = 'Maria';
  Color _avatarBg = NazraColors.glow;
  Color _avatarFg = NazraColors.teal;

  String get _initials {
    final parts = _displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty);
    final letters = parts.map((p) => p[0]).take(2).join();
    return letters.isEmpty ? 'M' : letters.toUpperCase();
  }

  void _editName() {
    final controller = TextEditingController(text: _displayName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Your name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                setState(() => _displayName = value);
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _pickAvatarColor() {
    // Avatar background / text color pairs (no records, plain lists).
    const bgs = <Color>[
      NazraColors.glow,
      NazraColors.teal,
      Color(0xFF085453),
      Color(0xFF1D1B19),
      Color(0xFFC07722),
    ];
    const fgs = <Color>[
      NazraColors.teal,
      Colors.white,
      Colors.white,
      Colors.white,
      Colors.white,
    ];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change picture'),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < bgs.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _avatarBg = bgs[i];
                      _avatarFg = fgs[i];
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: bgs[i],
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initials,
                      style: GoogleFonts.newsreader(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: fgs[i],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void showSoon(BuildContext context, String name) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name screen coming soon')),
    );
  }
  bool _matches(String title, String subtitle) {
  if (_query.isEmpty) return true;
  final q = _query.toLowerCase();
  return title.toLowerCase().contains(q) ||
      subtitle.toLowerCase().contains(q);
}


  @override
  Widget build(BuildContext context) {
     final hasResults =
    _matches('Preferences', 'Interests and preferred sectors') ||
    _matches('Region & Locale', 'Country, timezone and date format') ||
    _matches('Theme', 'Light, dark or system') ||
    _matches('Security', 'Password and sign-in') ||
    _matches('Active Sessions', 'Where you are signed in') ||
    _matches('Activity', 'Account activity, last 30 days');
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NazraTopBar(),
                const SizedBox(height: 24),
                Text(
                  'Settings',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Manage your account, app and security.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),

                const SizedBox(height: 24),
Row(
  children: [
    GestureDetector(
      onTap: _pickAvatarColor,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: _avatarBg,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(
          _initials,
          style: GoogleFonts.newsreader(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: _avatarFg,
          ),
        ),
      ),
    ),
    const SizedBox(width: 14),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _editName,
            child: Text(
              _displayName,
              style: GoogleFonts.newsreader(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: NazraColors.dark,
              ),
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
        ],
      ),
    ),
  ],
),

const SizedBox(height: 20),
SettingsSearchField(
  onChanged: (value) {
    setState(() {
      _query = value;
    });
  },
),



                if (_matches('Preferences', 'Interests and preferred sectors') ||
                    _matches('Region & Locale', 'Country, timezone and date format'))
                  const NazraSectionDivider(title: 'Account'),
                if (_matches('Preferences', 'Interests and preferred sectors'))
                  SettingsRow(
                    icon: Icons.tune_outlined,
                    title: 'Preferences',
                    subtitle: 'Interests and preferred sectors',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const SettingsPreferencesScreen(),
                        ),
                      );
                    },
                  ),
                if (_matches('Region & Locale', 'Country, timezone and date format'))
                  SettingsRow(
                    icon: Icons.language_outlined,
                    title: 'Region & Locale',
                    subtitle: 'Country, timezone and date format',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsRegionScreen(),
                        ),
                      );
                    },
                  ),
                if (_matches('Theme', 'Light, dark or system'))
                  const NazraSectionDivider(title: 'Appearance'),
                if (_matches('Theme', 'Light, dark or system'))
                  SettingsRow(
                    icon: Icons.wb_sunny_outlined,
                    title: 'Theme',
                    subtitle: 'Light, dark or system',
                    trailing: 'Light',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const SettingsAppearanceScreen(),
                        ),
                      );
                    },
                  ),




                if (_matches('Security', 'Password and sign-in') ||
                    _matches('Active Sessions', 'Where you are signed in') ||
                    _matches('Activity', 'Account activity, last 30 days'))
                  const NazraSectionDivider(title: 'Security & privacy'),
                if (_matches('Security', 'Password and sign-in'))
                  SettingsRow(
                    icon: Icons.shield_outlined,
                    title: 'Security',
                    subtitle: 'Password and sign-in',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsSecurityScreen(),
                        ),
                      );
                    },
                  ),

                if (_matches('Active Sessions', 'Where you are signed in'))
                  SettingsRow(
                    icon: Icons.devices_outlined,
                    title: 'Active Sessions',
                    subtitle: 'Where you are signed in',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const SettingsActiveSessionsScreen(),
                        ),
                      );
                    },
                  ),
                if (_matches('Activity', 'Account activity, last 30 days'))
                  SettingsRow(
                    icon: Icons.history_outlined,
                    title: 'Activity',
                    subtitle: 'Account activity, last 30 days',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsActivityScreen(),
                        ),
                      );
                    },
                  ),
                if (_query.isNotEmpty && !hasResults)
  Padding(
    padding: const EdgeInsets.only(top: 32),
    child: Center(
      child: Text(
        'No settings found',
        style: GoogleFonts.instrumentSans(
          fontSize: 15,
          color: NazraColors.muted,
        ),
      ),
    ),
  ),

              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        onTap: (index) {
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
}

// Settings: Profile screen
