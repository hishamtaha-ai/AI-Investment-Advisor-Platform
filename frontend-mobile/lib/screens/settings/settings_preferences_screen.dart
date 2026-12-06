// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';

class SettingsPreferencesScreen extends StatefulWidget {
  const SettingsPreferencesScreen({super.key});

  @override
  State<SettingsPreferencesScreen> createState() =>
      _SettingsPreferencesScreenState();
}

class _SettingsPreferencesScreenState extends State<SettingsPreferencesScreen> {
  final List<String> allInterests = ['AI', 'Technology', 'Healthcare', 'Energy'];
  final Set<String> selectedInterests = {'AI', 'Technology'};

  final List<String> allSectors = [
    'Technology',
    'Healthcare',
    'Energy',
    'Financial Services',
  ];
  final Set<String> selectedSectors = {'Technology', 'Energy'};

  Widget buildChip(String label, bool selected, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? NazraColors.teal : NazraColors.input,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: selected ? NazraColors.teal : NazraColors.chipBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected) ...[
            const Icon(Icons.check, size: 16, color: Colors.white),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: GoogleFonts.instrumentSans(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.white : NazraColors.dark,
            ),
          ),
        ],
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
                  'Preferences',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Used to tailor the news and companies you see.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),

                const SizedBox(height: 28),
Text(
  'Interests',
  style: GoogleFonts.instrumentSans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: NazraColors.dark,
  ),
),
const SizedBox(height: 12),
Wrap(
  spacing: 10,
  runSpacing: 10,
  children: allInterests.map((interest) {
    return buildChip(
      interest,
      selectedInterests.contains(interest),
      () {
        setState(() {
          if (selectedInterests.contains(interest)) {
            selectedInterests.remove(interest);
          } else {
            selectedInterests.add(interest);
          }
        });
      },
    );
  }).toList(),
),
const SizedBox(height: 28),
Text(
  'Preferred financial sectors',
  style: GoogleFonts.instrumentSans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: NazraColors.dark,
  ),
),
const SizedBox(height: 12),
Wrap(
  spacing: 10,
  runSpacing: 10,
  children: allSectors.map((sector) {
    return buildChip(
      sector,
      selectedSectors.contains(sector),
      () {
        setState(() {
          if (selectedSectors.contains(sector)) {
            selectedSectors.remove(sector);
          } else {
            selectedSectors.add(sector);
          }
        });
      },
    );
  }).toList(),
),
const SizedBox(height: 28),
SizedBox(
  width: double.infinity,
  height: 56,
  child: ElevatedButton(
    onPressed: () {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preferences saved.')),
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: NazraColors.teal,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    child: Text(
      'Save preferences',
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
      ),
    );
  }
}

// Settings: Region & Locale screen
