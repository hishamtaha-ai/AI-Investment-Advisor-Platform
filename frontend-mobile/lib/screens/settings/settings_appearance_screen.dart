// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';

class SettingsAppearanceScreen extends StatefulWidget {
  const SettingsAppearanceScreen({super.key});

  @override
  State<SettingsAppearanceScreen> createState() =>
      _SettingsAppearanceScreenState();
}

class _SettingsAppearanceScreenState extends State<SettingsAppearanceScreen> {
  String selectedTheme = 'Light';

  Widget buildThemeSegment(String title, IconData icon) {
    final bool selected = selectedTheme == title;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTheme = title;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? NazraColors.teal : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : NazraColors.dark,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: GoogleFonts.instrumentSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : NazraColors.dark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  'Appearance',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Choose how NAZRA looks on this device.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Theme',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: NazraColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: NazraColors.input,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      buildThemeSegment('Light', Icons.wb_sunny_outlined),
                      buildThemeSegment('Dark', Icons.dark_mode_outlined),
                      buildThemeSegment('System', Icons.settings_outlined),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'System follows your device setting.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 13,
                    color: NazraColors.gray,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Settings: Notifications screen
