import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class KalmahScreen extends StatefulWidget {
  const KalmahScreen({super.key});

  @override
  State<KalmahScreen> createState() => _KalmahScreenState();
}

class _KalmahScreenState extends State<KalmahScreen> {
  int _selectedKalmah = 0;

  final List<Map<String, dynamic>> _kalmah = [
    {
      'number': 1,
      'name': 'Kalima Tayyabah',
      'arabic': 'لَا إِلَٰهَ إِلَّا ٱللَّٰهُ مُحَمَّدٌ رَّسُولُ ٱللَّٰهِ',
      'transliteration': 'La ilaha illa Allah Muhammadur Rasul Allah',
      'translation': 'There is no god but Allah, Muhammad is the Messenger of Allah',
    },
    {
      'number': 2,
      'name': 'Kalima Shahadah',
      'arabic': 'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَّسُولُ ٱللَّٰهِ',
      'transliteration': 'Ashhadu an la ilaha illa Allah, wa ashhadu anna Muhammadan rasul Allah',
      'translation': 'I bear witness that there is no god but Allah, and I bear witness that Muhammad is the Messenger of Allah',
    },
    {
      'number': 3,
      'name': 'Kalima Tamjeed',
      'arabic': 'سُبْحَانَ ٱللَّٰهِ وَٱلْحَمْدُ لِلَّٰهِ وَلَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَٱللَّٰهُ أَكْبَرُ',
      'transliteration': 'Subhan Allah, walhamdulillah, wa la ilaha illa Allah, wallahu akbar',
      'translation': 'Glory be to Allah, and praise be to Allah, and there is no god but Allah, and Allah is the Greatest',
    },
    {
      'number': 4,
      'name': 'Kalima Tawheed',
      'arabic': 'لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ ٱلْمُلْكُ وَلَهُ ٱلْحَمْدُ',
      'transliteration': 'La ilaha illa Allah wahdahu la sharika lah, lahul mulku wa lahul hamd',
      'translation': 'There is no god but Allah, alone, without partner. To Him belongs sovereignty and praise',
    },
    {
      'number': 5,
      'name': 'Kalima Radde Kufr',
      'arabic': 'ٱللَّٰهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عَذَابِ جَهَنَّمَ',
      'transliteration': 'Allahumma inni a\'udhu bika min \'adhabi jahannam',
      'translation': 'O Allah, I seek refuge in You from the punishment of Hell',
    },
    {
      'number': 6,
      'name': 'Kalima Radd-e-Kufr',
      'arabic': 'أَعُوذُ بِٱللَّٰهِ مِنَ ٱلشَّيْطَانِ ٱلرَّجِيمِ',
      'transliteration': 'A\'udhu billahi minash shaytanir rajeem',
      'translation': 'I seek refuge in Allah from Satan, the accursed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Six Kalimahs'),
      ),
      body: Column(
        children: [
          // Kalmah Selector
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: AppColors.cardColor,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _kalmah.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedKalmah == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedKalmah = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primaryGreen : AppColors.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? AppColors.primaryGreen : Colors.grey[300]!,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${_kalmah[index]['number']}',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Kalmah Display
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Number Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Kalimah ${_kalmah[_selectedKalmah]['number']}',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Name
                  Text(
                    _kalmah[_selectedKalmah]['name'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Arabic Text
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      _kalmah[_selectedKalmah]['arabic'] as String,
                      style: GoogleFonts.amiri(
                        fontSize: 28,
                        height: 2.5,
                        color: AppColors.primaryGreen,
                      ),
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Transliteration
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Transliteration',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _kalmah[_selectedKalmah]['transliteration'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Translation
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Translation',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _kalmah[_selectedKalmah]['translation'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

