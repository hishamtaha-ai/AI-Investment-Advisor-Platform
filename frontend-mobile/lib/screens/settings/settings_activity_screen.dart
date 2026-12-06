// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';

class SettingsActivityScreen extends StatelessWidget {
  const SettingsActivityScreen({super.key});

  Widget eventRow(String title, String details, String date,
      {bool warn = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: warn ? const Color(0xFFC94A4A) : NazraColors.teal,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.instrumentSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: NazraColors.dark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                details,
                style: GoogleFonts.instrumentSans(
                  fontSize: 14,
                  color: NazraColors.gray,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          date,
          style: GoogleFonts.instrumentSans(
            fontSize: 13,
            color: NazraColors.gray,
          ),
        ),
      ],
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
                  'Activity',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'A read-only record of the last 30 days.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
                eventRow(
                  'Signed in',
                  'Chrome on Windows · Cairo, Egypt · 41.33.12.90',
                  'Today, 09:12',
                ),
                const Divider(height: 32),
                eventRow(
                  'Analysis run',
                  'Chrome on Windows · Cairo, Egypt',
                  'Today, 09:20',
                ),
                const Divider(height: 32),
                eventRow(
                  'Scenario run',
                  'Chrome on Windows · Cairo, Egypt',
                  'Today, 09:34',
                ),
                const Divider(height: 32),
                eventRow(
                  'Watchlist updated',
                  'Safari on iPhone · Cairo, Egypt',
                  'Yesterday, 18:04',
                ),
                const Divider(height: 32),
                eventRow(
                  'News saved',
                  'Safari on iPhone · Cairo, Egypt',
                  'Yesterday, 17:51',
                ),
                const Divider(height: 32),
                eventRow(
                  'Settings updated',
                  'Chrome on Windows · Cairo, Egypt',
                  '03/10/2026, 11:30',
                ),
                const Divider(height: 32),
                eventRow(
                  'Email changed',
                  'Chrome on Windows · Cairo, Egypt · 41.33.12.90',
                  '30/09/2026, 10:02',
                  warn: true,
                ),
                const Divider(height: 32),
                eventRow(
                  'Password changed',
                  'Safari on iPhone · Cairo, Egypt · 41.33.12.90',
                  '28/09/2026, 20:15',
                  warn: true,
                ),
                const Divider(height: 32),
                eventRow(
                  'Signed out',
                  'Safari on iPhone · Cairo, Egypt',
                  '28/09/2026, 20:40',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
