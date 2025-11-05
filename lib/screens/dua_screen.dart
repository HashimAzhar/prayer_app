import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class DuaScreen extends StatefulWidget {
  const DuaScreen({super.key});

  @override
  State<DuaScreen> createState() => _DuaScreenState();
}

class _DuaScreenState extends State<DuaScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<Map<String, dynamic>> categories = [
    {'name': 'All', 'icon': Icons.apps},
    {'name': 'Morning', 'icon': Icons.wb_twilight},
    {'name': 'Evening', 'icon': Icons.nights_stay},
    {'name': 'Travel', 'icon': Icons.flight_takeoff},
    {'name': 'Food', 'icon': Icons.restaurant},
    {'name': 'Health', 'icon': Icons.favorite},
  ];

  final List<Map<String, dynamic>> duas = [
    {
      'title': 'Dua for Morning',
      'arabic': 'اللهم بك أصبحنا وبك أمسينا، وبك نحيا وبك نموت وإليك النشور',
      'translation': 'O Allah, by You we enter the morning and by You we enter the evening, by You we live and by You we die, and to You is the resurrection.',
      'category': 'Morning',
      'isFavorite': false,
    },
    {
      'title': 'Dua for Travel',
      'arabic': 'اللهم إني أعوذ بك من وعثاء السفر وكآبة المنظر وسوء المنقلب في المال والأهل',
      'translation': 'O Allah, I seek refuge in You from the difficulties of travel, from having a sorrowful sight, and from finding evil when returning to property and family.',
      'category': 'Travel',
      'isFavorite': false,
    },
    {
      'title': 'Dua Before Eating',
      'arabic': 'اللهم بارك لنا فيه وأطعمنا خيراً منه',
      'translation': 'O Allah, bless it for us and feed us with what is better than it.',
      'category': 'Food',
      'isFavorite': false,
    },
    {
      'title': 'Dua for Evening',
      'arabic': 'اللهم بك أمسينا وبك أصبحنا وبك نحيا وبك نموت وإليك المصير',
      'translation': 'O Allah, by You we enter the evening and by You we enter the morning, by You we live and by You we die, and to You is the return.',
      'category': 'Evening',
      'isFavorite': false,
    },
  ];

  List<Map<String, dynamic>> get _filteredDuas {
    var filtered = duas.where((dua) {
      final matchesCategory = _selectedCategory == 'All' || dua['category'] == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          dua['title'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
          dua['translation'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dua'),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.cardColor,
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search Dua...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.backgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Categories
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = _selectedCategory == category['name'];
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
                      color: isSelected ? AppColors.primaryGreen : AppColors.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? AppColors.primaryGreen : Colors.grey[300]!,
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

          // Duas List
          Expanded(
            child: _filteredDuas.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No dua found',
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
                    itemCount: _filteredDuas.length,
                    itemBuilder: (context, index) {
                      return _buildDuaCard(_filteredDuas[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDuaCard(Map<String, dynamic> dua) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  dua['title'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  dua['isFavorite'] as bool ? Icons.favorite : Icons.favorite_border,
                  color: dua['isFavorite'] as bool ? Colors.red : AppColors.textSecondary,
                ),
                onPressed: () {
                  setState(() {
                    dua['isFavorite'] = !(dua['isFavorite'] as bool);
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            dua['arabic'] as String,
            style: GoogleFonts.amiri(
              fontSize: 20,
              height: 2,
              color: AppColors.primaryGreen,
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              dua['translation'] as String,
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.6,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

