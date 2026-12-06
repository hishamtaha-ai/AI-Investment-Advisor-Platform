// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/nazra_colors.dart';
import '../../widgets/nazra_top_bar.dart';
import '../../widgets/nazra_input.dart';

class SettingsRegionScreen extends StatefulWidget {
  const SettingsRegionScreen({super.key});

  @override
  State<SettingsRegionScreen> createState() => _SettingsRegionScreenState();
}

class _SettingsRegionScreenState extends State<SettingsRegionScreen> {
  
  final countryController = TextEditingController(text: 'Egypt');
final timezoneController = TextEditingController(text: '(GMT+02:00) Cairo');
final dateFormatController = TextEditingController(text: 'DD/MM/YYYY');
final currencyController =
    TextEditingController(text: 'EGP – Egyptian Pound');

@override
void dispose() {
  countryController.dispose();
  timezoneController.dispose();
  dateFormatController.dispose();
  currencyController.dispose();
  super.dispose();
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
                  color: NazraColors.dark,
                ),
              ),
            ),
            const Divider(height: 1),
            ...options.map(
              (item) => ListTile(
                title: Text(item,
                    style: GoogleFonts.instrumentSans(fontSize: 15)),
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
                  'Region & Locale',
                  style: GoogleFonts.newsreader(
                    fontSize: 34,
                    fontWeight: FontWeight.w400,
                    color: NazraColors.dark,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'How dates and times appear across NEXUS.',
                  style: GoogleFonts.instrumentSans(
                    fontSize: 15,
                    color: NazraColors.gray,
                  ),
                ),
                const SizedBox(height: 28),
NazraInput(
  label: 'Country',
  hint: 'Select country',
  icon: Icons.language_outlined,
  suffixIcon: Icons.keyboard_arrow_down,
  controller: countryController,
  readOnly: true,
  onTap: () => showSimpleSelector(
    title: 'Select Country',
    options: [
      'Egypt',
      'United Arab Emirates',
      'Saudi Arabia',
      'United Kingdom',
      'United States',
    ],
    controller: countryController,
  ),
),
const SizedBox(height: 16),
NazraInput(
  label: 'Time zone',
  hint: 'Select time zone',
  icon: Icons.access_time_outlined,
  suffixIcon: Icons.keyboard_arrow_down,
  controller: timezoneController,
  readOnly: true,
  onTap: () => showSimpleSelector(
    title: 'Select Time Zone',
    options: [
      '(GMT+02:00) Cairo',
      '(GMT+00:00) London',
      '(GMT+03:00) Riyadh',
      '(GMT+04:00) Dubai',
      '(GMT-05:00) New York',
    ],
    controller: timezoneController,
  ),
),

const SizedBox(height: 16),
NazraInput(
  label: 'Date format',
  hint: 'Select date format',
  icon: Icons.calendar_today_outlined,
  suffixIcon: Icons.keyboard_arrow_down,
  controller: dateFormatController,
  readOnly: true,
  onTap: () => showSimpleSelector(
    title: 'Select Date Format',
    options: ['DD/MM/YYYY', 'MM/DD/YYYY', 'YYYY-MM-DD'],
    controller: dateFormatController,
  ),
),

const SizedBox(height: 28),
SizedBox(
  width: double.infinity,
  height: 56,
  child: ElevatedButton(
    onPressed: () {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Region settings saved.')),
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


// Settings: Appearance screen
