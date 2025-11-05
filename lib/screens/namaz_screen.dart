import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../models/prayer_time.dart';

class NamazScreen extends StatefulWidget {
  const NamazScreen({super.key});

  @override
  State<NamazScreen> createState() => _NamazScreenState();
}

class _NamazScreenState extends State<NamazScreen> {
  String _selectedPrayer = 'Fajr';

  final List<PrayerTime> prayers = [
    PrayerTime(name: 'Fajr', time: '5:24 am', arabicName: 'الفجر', isNext: false),
    PrayerTime(name: 'Dhuhr', time: '11:56 am', arabicName: 'الظهر', isNext: false),
    PrayerTime(name: 'Asr', time: '3:22 pm', arabicName: 'العصر', isNext: false),
    PrayerTime(name: 'Maghrib', time: '5:00 pm', arabicName: 'المغرب', isNext: false),
    PrayerTime(name: 'Isha', time: '6:27 pm', arabicName: 'العشاء', isNext: false),
  ];

  final Map<String, List<Map<String, dynamic>>> _prayerSteps = {
    'Fajr': [
      {'step': 1, 'title': 'Niyyah (Intention)', 'description': 'Make intention in your heart'},
      {'step': 2, 'title': 'Takbir', 'description': 'Raise hands and say "Allahu Akbar"'},
      {'step': 3, 'title': 'Qiyam', 'description': 'Stand and recite Surah Al-Fatihah'},
      {'step': 4, 'title': 'Ruku', 'description': 'Bow and say "Subhana Rabbiyal Azeem"'},
      {'step': 5, 'title': 'Sujud', 'description': 'Prostrate and say "Subhana Rabbiyal A\'la"'},
    ],
    'Dhuhr': [
      {'step': 1, 'title': 'Niyyah (Intention)', 'description': 'Make intention in your heart'},
      {'step': 2, 'title': 'Takbir', 'description': 'Raise hands and say "Allahu Akbar"'},
      {'step': 3, 'title': 'Qiyam', 'description': 'Stand and recite Surah Al-Fatihah'},
      {'step': 4, 'title': 'Ruku', 'description': 'Bow and say "Subhana Rabbiyal Azeem"'},
      {'step': 5, 'title': 'Sujud', 'description': 'Prostrate and say "Subhana Rabbiyal A\'la"'},
    ],
  };

  List<Map<String, dynamic>> get _currentSteps {
    return _prayerSteps[_selectedPrayer] ?? _prayerSteps['Fajr']!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Namaz Guide'),
      ),
      body: Column(
        children: [
          // Prayer Selection
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: AppColors.cardColor,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: prayers.length,
              itemBuilder: (context, index) {
                final prayer = prayers[index];
                final isSelected = _selectedPrayer == prayer.name;
                final prayerColor = _getPrayerColor(prayer.name);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPrayer = prayer.name;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? prayerColor : AppColors.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? prayerColor : Colors.grey[300]!,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          prayer.name,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          prayer.time,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Prayer Steps
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Prayer Info Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        _selectedPrayer,
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        prayers.firstWhere((p) => p.name == _selectedPrayer).arabicName,
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_currentSteps.length} Rakat',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Prayer Steps',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                ..._currentSteps.map((step) => _buildStepCard(step)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(Map<String, dynamic> step) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step['step'].toString(),
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step['title'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  step['description'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getPrayerColor(String prayerName) {
    switch (prayerName) {
      case 'Fajr':
        return AppColors.fajrColor;
      case 'Dhuhr':
        return AppColors.dhuhrColor;
      case 'Asr':
        return AppColors.asrColor;
      case 'Maghrib':
        return AppColors.maghribColor;
      case 'Isha':
        return AppColors.ishaColor;
      default:
        return AppColors.primaryGreen;
    }
  }
}

