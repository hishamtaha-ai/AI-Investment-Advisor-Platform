// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';
import '../../widgets/nazra_input.dart';

class SettingsProfileScreen extends StatefulWidget {
  const SettingsProfileScreen({super.key});

  @override
  State<SettingsProfileScreen> createState() => _SettingsProfileScreenState();
}

class _SettingsProfileScreenState extends State<SettingsProfileScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();



  @override
void dispose() {
  firstNameController.dispose();
  lastNameController.dispose();
  emailController.dispose();
  dobController.dispose();
  super.dispose();
}

Future<void> pickDateOfBirth() async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: DateTime(2004, 1, 1),
    firstDate: DateTime(1940),
    lastDate: DateTime.now(),
  );
  if (picked != null) {
    final day = picked.day.toString().padLeft(2, '0');
    final month = picked.month.toString().padLeft(2, '0');
    final year = picked.year.toString();
    setState(() {
      dobController.text = '$day/$month/$year';
    });
  }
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
                  'Profile',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your name, email and date of birth.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
Row(
  children: [
    Container(
      width: 64,
      height: 64,
      decoration: const BoxDecoration(
        color: NazraColors.glow,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        'AV',
        style: GoogleFonts.newsreader(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: NazraColors.teal,
        ),
      ),
    ),
    const SizedBox(width: 16),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Change photo',
                style: GoogleFonts.instrumentSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: NazraColors.teal,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Remove',
                style: GoogleFonts.instrumentSans(
                  fontSize: 15,
                  color: NazraColors.muted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'JPG or PNG, up to 5 MB.',
            style: GoogleFonts.instrumentSans(
              fontSize: 13,
              color: NazraColors.muted,
            ),
          ),
        ],
      ),
    ),
  ],
),
                const SizedBox(height: 28),
               Row(
  children: [
    Expanded(
      child: NazraInput(
        label: 'First name',
        hint: 'Enter first name',
        controller: firstNameController,
      ),
    ),
    const SizedBox(width: 12),
    Expanded(
      child: NazraInput(
        label: 'Last name',
        hint: 'Enter last name',
        controller: lastNameController,
      ),
    ),
  ],
),

                const SizedBox(height: 16),
                NazraInput(
                  label: 'Email address',
                  hint: 'Enter email address',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  helperText: 'Changing your email requires verification. Do it under Security.',

                ),
                const SizedBox(height: 16),
                             NazraInput(
                  label: 'Date of birth',
                  hint: 'DD/MM/YYYY',
                  icon: Icons.calendar_today_outlined,
                  controller: dobController,
                  helperText: 'Shown in your selected date format.',
                  readOnly: true,
                  onTap: pickDateOfBirth,
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Profile updated.')),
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
                      'Save changes',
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

// Settings: Preferences screen
