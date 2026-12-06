// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';

class SettingsNotificationsScreen extends StatefulWidget {
  const SettingsNotificationsScreen({super.key});

  @override
  State<SettingsNotificationsScreen> createState() =>
      _SettingsNotificationsScreenState();
}

class _SettingsNotificationsScreenState
    extends State<SettingsNotificationsScreen> {
  bool emailNotifications = true;
  bool marketAlerts = true;
  bool companyAlerts = true;
  bool newsAlerts = false;

  Widget buildToggleRow(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.instrumentSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: NazraColors.dark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.instrumentSans(
                  fontSize: 14,
                  color: NazraColors.gray,
                ),
              ),
            ],
          ),
        ),
       Switch(
  value: value,
  onChanged: onChanged,
  activeThumbColor: Colors.white,     
  activeTrackColor: NazraColors.teal, 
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
                  'Notifications',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Choose what NAZRA can alert you about.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
                buildToggleRow(
                  'Email notifications',
                  'Receive alerts and updates by email.',
                  emailNotifications,
                  (v) => setState(() => emailNotifications = v),
                ),
                const Divider(height: 32),
                buildToggleRow(
                  'Market alerts',
                  'Notable moves in the markets you follow.',
                  marketAlerts,
                  (v) => setState(() => marketAlerts = v),
                ),
                const Divider(height: 32),
                buildToggleRow(
                  'Company alerts',
                  'Updates on companies you track.',
                  companyAlerts,
                  (v) => setState(() => companyAlerts = v),
                ),
                const Divider(height: 32),
                buildToggleRow(
                  'News alerts',
                  'Important stories in your sectors.',
                  newsAlerts,
                  (v) => setState(() => newsAlerts = v),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// Settings: Security screen (not the auth SecuritySettingsScreen)
