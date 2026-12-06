// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';
import '../../widgets/nazra_section_divider.dart';
import '../../widgets/nazra_input.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstNameController = TextEditingController(text: '');
  final lastNameController = TextEditingController(text: '');
  final dobController = TextEditingController(text: '');
  final emailController = TextEditingController(text: '');
  final passwordController = TextEditingController();
  final countryController = TextEditingController(text: 'Egypt');
  final timezoneController = TextEditingController(text: '(GMT+02:00) Cairo');

  final List<String> allSectors = [
    'Technology',
    'Financial Services',
    'Healthcare',
    'Energy',
    'Industrials',
    'Consumer',
    'Real Estate',
    'Telecommunications',
  ];

  final Set<String> selectedSectors = {'Technology', 'Financial Services'};
  bool acceptTerms = true;
  bool acceptPrivacy = true;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    dobController.dispose();
    emailController.dispose();
    passwordController.dispose();
    countryController.dispose();
    timezoneController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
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

  void showSimpleSelector({
    required String title,
    required List<String> options,
    required TextEditingController controller,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  title,
                  style: GoogleFonts.newsreader(
                    fontSize: 20,
                    color: NazraColors .dark,
                  ),
                ),
              ),
              const Divider(height: 1),
              ...options.map(
                (item) => ListTile(
                  title: Text(item, style: GoogleFonts.instrumentSans(fontSize: 15)),
                  trailing: controller.text == item
                      ? const Icon(Icons.check, color: NazraColors.teal)
                      : null,
                  onTap: () {
                    setState(() {
                      controller.text = item;
                    });
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void createAccount() {
    final email = emailController.text.trim();
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        dobController.text.isEmpty ||
        email.isEmpty ||
        passwordController.text.isEmpty) {
      showMessage('Please fill in all required fields.');
      return;
    }

    if (!acceptTerms || !acceptPrivacy) {
      showMessage('Please accept terms and policies.');
      return;
    }

    Navigator.popUntil(context, (route) => route.isFirst);
    showMessage('Account created successfully!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NazraTopBar(),
              const SizedBox(height: 18),
              Text(
                'Create your account',
                style: GoogleFonts.newsreader(
                  fontSize: 34,
                  fontWeight: FontWeight.w400,
                  color: NazraColors .dark,
                  height: 1.12,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Tell us a little about you to tailor your market stream.',
                style: GoogleFonts.instrumentSans(
                  fontSize: 15,
                  color: NazraColors.gray,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _buildProgressSegment(isActive: true),
                  const SizedBox(width: 6),
                  _buildProgressSegment(isActive: true),
                  const SizedBox(width: 6),
                  _buildProgressSegment(isActive: true),
                  const SizedBox(width: 6),
                  _buildProgressSegment(isActive: false),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: NazraInput(
                      label: 'First name',
                      hint: 'Alistair',
                      controller: firstNameController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: NazraInput(
                      label: 'Last name',
                      hint: 'Vance',
                      controller: lastNameController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              NazraInput(
                label: 'Date of birth',
                hint: 'DD/MM/YYYY',
                icon: Icons.calendar_today_outlined,
                controller: dobController,
                readOnly: true,
                onTap: pickDateOfBirth,
              ),
              const SizedBox(height: 16),
              NazraInput(
                label: 'Email',
                hint: 'a.vance@bridgewater.com',
                icon: Icons.mail_outline,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              NazraInput(
                label: 'Password',
                hint: 'Min. 12 characters',
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
                helperText: 'Use upper and lower case, a digit and a symbol.',
              ),
              const NazraSectionDivider(title: 'Interests'),
              Text(
                'Preferred sectors — choose any that apply.',
                style: GoogleFonts.instrumentSans(
                  fontSize: 12.5,
                  color: NazraColors.muted,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: allSectors.map((sector) {
                  final bool isSelected = selectedSectors.contains(sector);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selectedSectors.remove(sector);
                        } else {
                          selectedSectors.add(sector);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: isSelected ? NazraColors.teal : NazraColors.input,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? NazraColors.teal : NazraColors.chipBorder,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isSelected) ...[
                            const Icon(Icons.check, size: 16, color: Colors.white),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            sector,
                            style: GoogleFonts.instrumentSans(
                              fontSize: 14,
                              color: isSelected ? Colors.white : NazraColors.gray,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const NazraSectionDivider(title: 'Region'),
              NazraInput(
                label: 'Country',
                hint: 'Select country',
                icon: Icons.language,
                suffixIcon: Icons.keyboard_arrow_down,
                controller: countryController,
                readOnly: true,
                onTap: () => showSimpleSelector(
                  title: 'Select Country',
                  options: ['Egypt', 'United Arab Emirates', 'Saudi Arabia', 'United Kingdom', 'United States'],
                  controller: countryController,
                ),
              ),
              const SizedBox(height: 16),
              NazraInput(
                label: 'Timezone',
                hint: 'Select timezone',
                icon: Icons.language,
                suffixIcon: Icons.keyboard_arrow_down,
                controller: timezoneController,
                readOnly: true,
                onTap: () => showSimpleSelector(
                  title: 'Select Timezone',
                  options: ['(GMT+02:00) Cairo', '(GMT+03:00) Riyadh', '(GMT+04:00) Dubai', '(GMT+00:00) London', '(GMT-05:00) New York'],
                  controller: timezoneController,
                ),
              ),
              const NazraSectionDivider(title: 'Agreements'),
              _buildAgreementRow(
                value: acceptTerms,
                onChanged: () => setState(() => acceptTerms = !acceptTerms),
                prefixText: 'I accept the ',
                linkText: 'Terms of Service',
                suffixText: '.',
              ),
              const SizedBox(height: 14),
              _buildAgreementRow(
                value: acceptPrivacy,
                onChanged: () => setState(() => acceptPrivacy = !acceptPrivacy),
                prefixText: 'I accept the ',
                linkText: 'Privacy Policy',
                suffixText: ' and how my data is handled.',
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: NazraColors.teal,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Create account',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 14,
                      color: NazraColors.gray,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Sign in',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: NazraColors.teal,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSegment({required bool isActive}) {
    return Expanded(
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          color: isActive ? NazraColors.teal : NazraColors.disabledBg,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildAgreementRow({
    required bool value,
    required VoidCallback onChanged,
    required String prefixText,
    required String linkText,
    required String suffixText,
  }) {
    return GestureDetector(
      onTap: onChanged,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: value ? NazraColors.teal : NazraColors.input,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(
                color: value ? NazraColors.teal : NazraColors.chipBorder,
                width: 1.5,
              ),
            ),
            child: value ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.instrumentSans(
                  fontSize: 14,
                  color: NazraColors.gray,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: prefixText),
                  TextSpan(
                    text: linkText,
                    style: const TextStyle(
                      color: NazraColors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: suffixText),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
