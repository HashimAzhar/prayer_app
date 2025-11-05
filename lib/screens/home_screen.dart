import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../models/prayer_time.dart';
import 'dua_screen.dart';
import 'islamic_calendar_screen.dart';
import 'allah_names_screen.dart';
import 'azkar_screen.dart';
import 'tasbih_screen.dart';
import 'namaz_screen.dart';
import 'qibla_screen.dart';
import 'nearby_mosques_screen.dart';
import 'kalmah_screen.dart';
import 'islamic_events_screen.dart';
import 'history_places_screen.dart';
import 'quran_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<PrayerTime> prayerTimes = [
    PrayerTime(
      name: 'Fajr',
      time: '5:24 am',
      arabicName: 'الفجر',
      isNext: false,
    ),
    PrayerTime(
      name: 'Dhuhr',
      time: '11:56 am',
      arabicName: 'الظهر',
      isNext: false,
    ),
    PrayerTime(
      name: 'Asr',
      time: '3:22 pm',
      arabicName: 'العصر',
      isNext: false,
    ),
    PrayerTime(
      name: 'Maghrib',
      time: '5:00 pm',
      arabicName: 'المغرب',
      isNext: true,
    ),
    PrayerTime(
      name: 'Isha',
      time: '6:27 pm',
      arabicName: 'العشاء',
      isNext: false,
    ),
  ];

  final List<Map<String, dynamic>> mainFeatures = [
    {'name': 'Dua', 'icon': Icons.favorite, 'color': const Color(0xFF2196F3)},
    {
      'name': 'Islamic Calendar',
      'icon': Icons.calendar_month,
      'color': const Color(0xFFF44336),
    },
    {
      'name': 'Allah Names',
      'icon': Icons.star,
      'color': const Color(0xFFE91E63),
    },
    {'name': 'Azkar', 'icon': Icons.favorite, 'color': const Color(0xFF9C27B0)},
    {'name': 'Tasbeeh', 'icon': Icons.toll, 'color': const Color(0xFF9E9E9E)},
    {'name': 'Namaz', 'icon': Icons.mosque, 'color': const Color(0xFF4CAF50)},
    {
      'name': 'Qibla Compass',
      'icon': Icons.explore,
      'color': const Color(0xFF2D6A4F),
    },
    {
      'name': 'Nearby Mosques',
      'icon': Icons.location_city,
      'color': const Color(0xFFFF9800),
    },
    {
      'name': 'Kalmah',
      'icon': Icons.text_fields,
      'color': const Color(0xFF4CAF50),
    },
    {
      'name': 'Islamic Events',
      'icon': Icons.event,
      'color': const Color(0xFF03A9F4),
    },
    {
      'name': 'History Places',
      'icon': Icons.place,
      'color': const Color(0xFFF44336),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final gregorianDate = '02 September, 2025';
    final hijriDate = '9 Raby\' al awal, 1447';
    final nextPrayer = prayerTimes.firstWhere((p) => p.isNext);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Teal-Green Section
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF2D6A4F),
                      const Color(0xFF2D6A4F).withOpacity(0.9),
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Qibla Compass',
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.red[300],
                                        size: 16,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        'Islamabad',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Find your Qibla exact location',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: Column(
                                    children: [
                                      _buildCoordinateCard(
                                        'Longitude',
                                        '2.235324654',
                                      ),
                                      const SizedBox(height: 8),
                                      _buildCoordinateCard(
                                        'Latitude',
                                        '2.235324654',
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(flex: 6, child: _buildCompass()),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Next prayer (${nextPrayer.name})',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      nextPrayer.time.toUpperCase(),
                                      style: GoogleFonts.poppins(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(
                                  Icons.open_in_full,
                                  color: Colors.white.withOpacity(0.7),
                                  size: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  gregorianDate,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                ),
                                Text(
                                  hijriDate,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom White Section
            Expanded(
              flex: 7,
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        'Main Features',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const QuranScreen(),
                            ),
                          );
                        },
                        child: _buildReadQuranCard(),
                      ),
                      const SizedBox(height: 20),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.9,
                            ),
                        itemCount: mainFeatures.length,
                        itemBuilder: (context, index) =>
                            _buildFeatureItem(mainFeatures[index]),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Text(
                              'Prayer Time',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              '35 mints remaining in next namaz',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.end,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: prayerTimes.length,
                          itemBuilder: (context, index) =>
                              _buildPrayerTimeCard(prayerTimes[index]),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Dua of the day',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildDuaCard(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoordinateCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompass() {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.1),
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
        ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/compass.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
      ),
    );
  }

  Widget _buildReadQuranCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFF9800).withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book,
              color: Color(0xFFFF9800),
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Read Quran',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Read Qur\'an - Guidance, peace, and blessings in every verse',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(Map<String, dynamic> feature) {
    final color = feature['color'] as Color? ?? AppColors.primaryGreen;
    final featureName = feature['name'] as String;
    
    return GestureDetector(
      onTap: () => _navigateToFeature(featureName),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(feature['icon'] as IconData, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            featureName,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _navigateToFeature(String featureName) {
    Widget? screen;
    
    switch (featureName) {
      case 'Dua':
        screen = const DuaScreen();
        break;
      case 'Islamic Calendar':
        screen = const IslamicCalendarScreen();
        break;
      case 'Allah Names':
        screen = const AllahNamesScreen();
        break;
      case 'Azkar':
        screen = const AzkarScreen();
        break;
      case 'Tasbeeh':
        screen = const TasbihScreen();
        break;
      case 'Namaz':
        screen = const NamazScreen();
        break;
      case 'Qibla Compass':
        screen = const QiblaScreen();
        break;
      case 'Nearby Mosques':
        screen = const NearbyMosquesScreen();
        break;
      case 'Kalmah':
        screen = const KalmahScreen();
        break;
      case 'Islamic Events':
        screen = const IslamicEventsScreen();
        break;
      case 'History Places':
        screen = const HistoryPlacesScreen();
        break;
      default:
        return;
    }
    
    if (screen != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => screen!),
      );
    }
  }

  Widget _buildPrayerTimeCard(PrayerTime prayer) {
    final isNext = prayer.isNext;
    return Container(
      width: 85,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: isNext ? const Color(0xFF2D6A4F) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isNext ? const Color(0xFF2D6A4F) : Colors.grey[200]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            prayer.name,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isNext ? Colors.white : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            prayer.time,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isNext ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDuaCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Text(
        'اللهم لك الحمد أنت كنونيه، أسألك من غيره وغير ما صنع له، وأعوذ بك من شره وشر ما صنعه له.',
        style: GoogleFonts.amiri(
          fontSize: 18,
          height: 2.2,
          color: AppColors.textPrimary,
        ),
        textAlign: TextAlign.center,
        // textDirection: TextDirection.rtl,
      ),
    );
  }
}
