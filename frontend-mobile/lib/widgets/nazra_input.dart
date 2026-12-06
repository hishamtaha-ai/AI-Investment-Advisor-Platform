// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/nazra_colors.dart';

class NazraInput extends StatefulWidget {
  final String label;
  final String hint;
  final IconData? icon;
  final IconData? suffixIcon;
  final String? helperText;
  final TextEditingController controller;
  final bool isPassword;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextInputType keyboardType;

  const NazraInput({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.icon,
    this.suffixIcon,
    this.helperText,
    this.isPassword = false,
    this.readOnly = false,
    this.onTap,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<NazraInput> createState() => _NazraInputState();
}

class _NazraInputState extends State<NazraInput> {
  final FocusNode focusNode = FocusNode();
  bool isFocused = false;
  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(updateFocus);
  }

  void updateFocus() {
    setState(() {
      isFocused = focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    focusNode.removeListener(updateFocus);
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: GoogleFonts.instrumentSans(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: NazraColors.dark,
          ),
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isFocused ? Colors.white : NazraColors.input,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isFocused ? NazraColors.teal : NazraColors.border,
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
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 20, color: NazraColors.gray),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: focusNode,
                  readOnly: widget.readOnly,
                  onTap: widget.onTap,
                  keyboardType: widget.keyboardType,
                  obscureText: widget.isPassword && hidePassword,
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.dark,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.hint,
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
              if (widget.isPassword)
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 20,
                    color: NazraColors.gray,
                  ),
                )
              else if (widget.suffixIcon != null)
                Icon(widget.suffixIcon, size: 20, color: NazraColors.gray),
            ],
          ),
        ),
        if (widget.helperText != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.helperText!,
            style: GoogleFonts.instrumentSans(
              fontSize: 12.5,
              color: NazraColors.muted,
            ),
          ),
        ],
      ],
    );
  }
}

// One row in the settings hub
