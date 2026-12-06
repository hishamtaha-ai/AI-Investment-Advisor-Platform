// Split from main.dart (NEXUS mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/nazra_colors.dart';

class SettingsSearchField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  const SettingsSearchField({super.key, required this.onChanged});

  @override
  State<SettingsSearchField> createState() => _SettingsSearchFieldState();
}

class _SettingsSearchFieldState extends State<SettingsSearchField> {
  final FocusNode focusNode = FocusNode();
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      setState(() {
        isFocused = focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isFocused ? Colors.white : NazraColors.input,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFocused ? NazraColors.teal : Colors.transparent,
          width: isFocused ? 1.5 : 1,
        ),
        boxShadow: isFocused
            ? [
                const BoxShadow(
                  color: NazraColors.glow,
                  blurRadius: 7,
                  spreadRadius: 3,
                ),
              ]
            : [],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: NazraColors.muted, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              focusNode: focusNode,
              onChanged: widget.onChanged,
              style: GoogleFonts.instrumentSans(
                fontSize: 15,
                color: NazraColors.dark,
              ),
              decoration: InputDecoration(
                hintText: 'Search settings',
                hintStyle: GoogleFonts.instrumentSans(
                  fontSize: 15,
                  color: NazraColors.muted,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// Settings hub: list of settings sections
