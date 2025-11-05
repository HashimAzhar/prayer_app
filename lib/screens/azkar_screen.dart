import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  String _selectedCategory = 'Morning';

  final List<Map<String, dynamic>> categories = [
    {'name': 'Morning', 'icon': Icons.wb_twilight, 'color': AppColors.fajrColor},
    {'name': 'Evening', 'icon': Icons.nights_stay, 'color': AppColors.ishaColor},
    {'name': 'After Prayer', 'icon': Icons.mosque, 'color': AppColors.primaryGreen},
    {'name': 'Before Sleep', 'icon': Icons.bedtime, 'color': AppColors.primaryGold},
  ];

  final List<Map<String, dynamic>> azkar = [
    {
      'category': 'Morning',
      'arabic': 'أستغفر الله العظيم',
      'transliteration': 'Astaghfirullah al-Azeem',
      'translation': 'I seek forgiveness from Allah, the Most Great',
      'count': 100,
    },
    {
      'category': 'Morning',
      'arabic': 'سبحان الله',
      'transliteration': 'Subhan Allah',
      'translation': 'Glory be to Allah',
      'count': 33,
    },
    {
      'category': 'Evening',
      'arabic': 'الحمد لله',
      'transliteration': 'Alhamdulillah',
      'translation': 'Praise be to Allah',
      'count': 33,
    },
    {
      'category': 'Evening',
      'arabic': 'الله أكبر',
      'transliteration': 'Allahu Akbar',
      'translation': 'Allah is the Greatest',
      'count': 33,
    },
    {
      'category': 'After Prayer',
      'arabic': 'لا إله إلا الله',
      'transliteration': 'La ilaha illa Allah',
      'translation': 'There is no god but Allah',
      'count': 1,
    },
  ];

  List<Map<String, dynamic>> get _filteredAzkar {
    return azkar.where((azkar) => azkar['category'] == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Azkar'),
      ),
      body: Column(
        children: [
          // Categories
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: AppColors.cardColor,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = _selectedCategory == category['name'];
                final color = category['color'] as Color;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategory = category['name'] as String;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? color : AppColors.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? color : Colors.grey[300]!,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category['icon'] as IconData,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          category['name'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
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

          // Azkar List
          Expanded(
            child: _filteredAzkar.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No azkar found',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredAzkar.length,
                    itemBuilder: (context, index) {
                      return _buildAzkarCard(_filteredAzkar[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildAzkarCard(Map<String, dynamic> azkar) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            azkar['arabic'] as String,
            style: GoogleFonts.amiri(
              fontSize: 24,
              height: 2,
              color: AppColors.primaryGreen,
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 12),
          Text(
            azkar['transliteration'] as String,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            azkar['translation'] as String,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.repeat, size: 16, color: AppColors.primaryGreen),
                const SizedBox(width: 6),
                Text(
                  'Repeat ${azkar['count']} times',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

