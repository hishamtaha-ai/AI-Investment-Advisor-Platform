// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';
import '../../widgets/nazra_input.dart';

class SettingsSecurityScreen extends StatefulWidget {
  const SettingsSecurityScreen({super.key});

  @override
  State<SettingsSecurityScreen> createState() => _SettingsSecurityScreenState();
}

class _SettingsSecurityScreenState extends State<SettingsSecurityScreen> {
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final currentEmailController = TextEditingController();
  final newEmailController = TextEditingController();
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());
  bool passwordUpdated = false;
  bool codeSent = false;
  int focusedOtp = -1;

  @override
  void initState() {
    super.initState();
    for (final f in otpFocusNodes) {
      f.addListener(updateOtpFocus);
    }
  }

  void updateOtpFocus() {
    int found = -1;
    for (int i = 0; i < otpFocusNodes.length; i++) {
      if (otpFocusNodes[i].hasFocus) {
        found = i;
      }
    }
    setState(() {
      focusedOtp = found;
    });
  }

  Widget otpBox(int index) {
    final bool isFocused = focusedOtp == index;
    return SizedBox(
      width: 48,
      height: 56,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isFocused ? Colors.white : NazraColors.input,
          borderRadius: BorderRadius.circular(12),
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
        child: TextField(
          controller: otpControllers[index],
          focusNode: otpFocusNodes[index],
          textAlign: TextAlign.center,
          textAlignVertical: TextAlignVertical.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.zero,
          ),
          style: GoogleFonts.instrumentSans(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: NazraColors.dark,
          ),
          onChanged: (value) {
            if (value.length == 1 && index < 5) {
              otpFocusNodes[index + 1].requestFocus();
            }
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    currentEmailController.dispose();
    newEmailController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.removeListener(updateOtpFocus);
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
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
                  'Security',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Change your password or the email you sign in with.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Change password',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: NazraColors.dark,
                  ),
                ),
                const SizedBox(height: 16),
                NazraInput(
                  label: 'Current password',
                  hint: 'Enter current password',
                  controller: currentPasswordController,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                NazraInput(
                  label: 'New password',
                  hint: 'Min. 12 characters',
                  controller: newPasswordController,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                NazraInput(
                  label: 'Confirm new password',
                  hint: 'Repeat new password',
                  controller: confirmPasswordController,
                  isPassword: true,
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        passwordUpdated = true;
                      });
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
                      'Update password',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                if (passwordUpdated) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: NazraColors.glow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outlined,
                          color: NazraColors.teal,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Password updated.',
                            style: GoogleFonts.instrumentSans(
                              fontSize: 15,
                              color: NazraColors.dark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 40),
                Text(
                  'Change email',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: NazraColors.dark,
                  ),
                ),
                const SizedBox(height: 16),
                NazraInput(
                  label: 'Current email',
                  hint: 'Enter current email',
                  controller: currentEmailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                NazraInput(
                  label: 'New email',
                  hint: 'Enter new email',
                  helperText:
                      "We'll send a 6-digit code to the new address to verify it.",
                  controller: newEmailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 28),
                if (!codeSent)
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          codeSent = true;
                        });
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
                        'Send verification code',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                if (codeSent) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: NazraColors.input,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outlined,
                          color: NazraColors.teal,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Code sent to the new address. Your email changes once it's verified.",
                            style: GoogleFonts.instrumentSans(
                              fontSize: 15,
                              color: NazraColors.dark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (int i = 0; i < 6; i++) otpBox(i),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Email verified.')),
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
                        'Verify new email',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Resend in 00:42',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        color: NazraColors.gray,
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

// Settings: Active Sessions screen
