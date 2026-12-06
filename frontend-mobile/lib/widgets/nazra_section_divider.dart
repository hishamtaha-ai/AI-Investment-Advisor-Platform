// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/nazra_colors.dart';

class NazraSectionDivider extends StatelessWidget {
  final String title;
  const NazraSectionDivider({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 12),
      child: Row(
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
            child: Divider(
              color: NazraColors.border,
              thickness: 1,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
