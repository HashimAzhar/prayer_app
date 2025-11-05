import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Mock favorite data - will be replaced with actual favorites from storage
  final List<Map<String, dynamic>> _favoriteDuas = [
    {
      'title': 'Dua for Morning',
      'arabic': 'اللهم بك أصبحنا وبك أمسينا',
    },
  ];

  final List<Map<String, dynamic>> _favoriteSurahs = [
    {
      'name': 'Al-Fatihah',
      'arabicName': 'الفاتحة',
      'number': 1,
    },
  ];

  final List<Map<String, dynamic>> _favoriteNames = [
    {
      'arabic': 'الرحمن',
      'transliteration': 'Ar-Rahman',
      'meaning': 'The Most Gracious',
    },
  ];

  final List<Map<String, dynamic>> _favoriteAzkar = [
    {
      'arabic': 'سبحان الله',
      'transliteration': 'Subhan Allah',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Duas'),
            Tab(text: 'Surahs'),
            Tab(text: 'Names'),
            Tab(text: 'Azkar'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFavoritesList(_favoriteDuas, 'Dua'),
          _buildFavoritesList(_favoriteSurahs, 'Surah'),
          _buildFavoritesList(_favoriteNames, 'Name'),
          _buildFavoritesList(_favoriteAzkar, 'Azkar'),
        ],
      ),
    );
  }

  Widget _buildFavoritesList(List<Map<String, dynamic>> items, String type) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Add items to favorites to see them here',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildFavoriteCard(items[index], type);
      },
    );
  }

  Widget _buildFavoriteCard(Map<String, dynamic> item, String type) {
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
          if (item.containsKey('title'))
            Text(
              item['title'] as String,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          if (item.containsKey('name'))
            Text(
              item['name'] as String,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          if (item.containsKey('arabic'))
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                item['arabic'] as String,
                style: GoogleFonts.amiri(
                  fontSize: 20,
                  height: 2,
                  color: AppColors.primaryGreen,
                ),
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
              ),
            ),
          if (item.containsKey('transliteration'))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                item['transliteration'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
