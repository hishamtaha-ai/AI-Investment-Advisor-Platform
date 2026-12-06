// Split from main.dart (NEXUS mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/nazra_colors.dart';

class NazraTopBar extends StatelessWidget {
  const NazraTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: NazraColors.input,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: NazraColors.border),
              ),
              child: const Icon(
                Icons.chevron_left,
                color: NazraColors.dark,
                size: 24,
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
          const SizedBox(width: 44),
        ],
      ),
    );
  }
}
