// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';

class SettingsActiveSessionsScreen extends StatefulWidget {
  const SettingsActiveSessionsScreen({super.key});

  @override
  State<SettingsActiveSessionsScreen> createState() =>
      _SettingsActiveSessionsScreenState();
}

class _SettingsActiveSessionsScreenState
    extends State<SettingsActiveSessionsScreen> {
  bool safariConfirm = false;
  bool firefoxConfirm = false;
  bool safariRevoked = false;
  bool firefoxRevoked = false;

  Widget sessionRow({
    required String title,
    required String location,
    required String details,
    required IconData icon,
    bool isCurrent = false,
    VoidCallback? onRevoke,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: NazraColors.glow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: NazraColors.teal),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.instrumentSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.dark,
                      ),
                    ),
                  ),
                  if (isCurrent)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: NazraColors.glow,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'This device',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: NazraColors.teal,
                        ),
                      ),
                    ),
                  if (!isCurrent && onRevoke != null)
                    GestureDetector(
                      onTap: onRevoke,
                      child: Text(
                        'Revoke',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFC94A4A),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                location,
                style: GoogleFonts.instrumentSans(
                  fontSize: 14,
                  color: NazraColors.gray,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                details,
                style: GoogleFonts.instrumentSans(
                  fontSize: 13,
                  color: NazraColors.gray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget confirmBox(
      String device, VoidCallback onCancel, VoidCallback onConfirm) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NazraColors.input,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sign out of $device? That device will need to sign in again.',
            style: GoogleFonts.instrumentSans(
              fontSize: 14,
              color: NazraColors.dark,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: onCancel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NazraColors.input,
                      foregroundColor: NazraColors.dark,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC94A4A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Revoke session'),
                  ),
                ),
              ),
            ],
          ),
        ],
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
                  'Active Sessions',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Where your account is currently signed in.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
                sessionRow(
                  title: 'Chrome on Windows',
                  location: 'Cairo, Egypt · 41.33.12.90',
                  details:
                      'Created 08/10/2026 09:12 · Active now · Expires 15/10/2026',
                  icon: Icons.devices_outlined,
                  isCurrent: true,
                ),
                if (!safariRevoked) ...[
                  const Divider(height: 32),
                  sessionRow(
                    title: 'Safari on iPhone',
                    location: 'Cairo, Egypt · 41.33.12.90',
                    details:
                        'Created 28/09/2026 20:10 · Active 2 hours ago · Expires 05/10/2026',
                    icon: Icons.phone_iphone_outlined,
                    onRevoke: () {
                      setState(() {
                        safariConfirm = true;
                      });
                    },
                  ),
                  if (safariConfirm)
                    confirmBox(
                      'Safari on iPhone',
                      () {
                        setState(() {
                          safariConfirm = false;
                        });
                      },
                      () {
                        setState(() {
                          safariRevoked = true;
                          safariConfirm = false;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Session revoked.')),
                        );
                      },
                    ),
                ],
                if (!firefoxRevoked) ...[
                  const Divider(height: 32),
                  sessionRow(
                    title: 'Firefox on macOS',
                    location: 'Alexandria, Egypt · 156.200.4.18',
                    details:
                        'Created 30/09/2026 14:02 · Active 3 days ago · Expires 07/10/2026',
                    icon: Icons.devices_outlined,
                    onRevoke: () {
                      setState(() {
                        firefoxConfirm = true;
                      });
                    },
                  ),
                  if (firefoxConfirm)
                    confirmBox(
                      'Firefox on macOS',
                      () {
                        setState(() {
                          firefoxConfirm = false;
                        });
                      },
                      () {
                        setState(() {
                          firefoxRevoked = true;
                          firefoxConfirm = false;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Session revoked.')),
                        );
                      },
                    ),
                ],
                if (!safariRevoked || !firefoxRevoked) ...[
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          safariRevoked = true;
                          firefoxRevoked = true;
                          safariConfirm = false;
                          firefoxConfirm = false;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'All other sessions revoked.')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC94A4A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Revoke all other sessions',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// Settings: Activity screen (read-only, no State needed)
