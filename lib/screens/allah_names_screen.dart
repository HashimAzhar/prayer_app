import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AllahNamesScreen extends StatefulWidget {
  const AllahNamesScreen({super.key});

  @override
  State<AllahNamesScreen> createState() => _AllahNamesScreenState();
}

class _AllahNamesScreenState extends State<AllahNamesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _names = [
    {
      'number': 1,
      'arabic': 'الرحمن',
      'transliteration': 'Ar-Rahman',
      'meaning': 'The Most Gracious',
      'isFavorite': false,
    },
    {
      'number': 2,
      'arabic': 'الرحيم',
      'transliteration': 'Ar-Rahim',
      'meaning': 'The Most Merciful',
      'isFavorite': false,
    },
    {
      'number': 3,
      'arabic': 'الملك',
      'transliteration': 'Al-Malik',
      'meaning': 'The King',
      'isFavorite': false,
    },
    {
      'number': 4,
      'arabic': 'القدوس',
      'transliteration': 'Al-Quddus',
      'meaning': 'The Holy',
      'isFavorite': false,
    },
    {
      'number': 5,
      'arabic': 'السلام',
      'transliteration': 'As-Salam',
      'meaning': 'The Source of Peace',
      'isFavorite': false,
    },
    {
      'number': 6,
      'arabic': 'المؤمن',
      'transliteration': 'Al-Mu\'min',
      'meaning': 'The Guardian of Faith',
      'isFavorite': false,
    },
    {
      'number': 7,
      'arabic': 'المهيمن',
      'transliteration': 'Al-Muhaymin',
      'meaning': 'The Protector',
      'isFavorite': false,
    },
    {
      'number': 8,
      'arabic': 'العزيز',
      'transliteration': 'Al-Aziz',
      'meaning': 'The Mighty',
      'isFavorite': false,
    },
    {
      'number': 9,
      'arabic': 'الجبار',
      'transliteration': 'Al-Jabbar',
      'meaning': 'The Compeller',
      'isFavorite': false,
    },
    {
      'number': 10,
      'arabic': 'المتكبر',
      'transliteration': 'Al-Mutakabbir',
      'meaning': 'The Majestic',
      'isFavorite': false,
    },
  ];

  List<Map<String, dynamic>> get _filteredNames {
    if (_searchQuery.isEmpty) return _names;
    return _names.where((name) {
      return name['transliteration']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          name['meaning']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          name['arabic'].toString().contains(_searchQuery);
    }).toList();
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
        title: const Text('99 Names of Allah'),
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
                hintText: 'Search names...',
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

          // Names List
          Expanded(
            child: _filteredNames.isEmpty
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
                          'No names found',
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
                    itemCount: _filteredNames.length,
                    itemBuilder: (context, index) {
                      return _buildNameCard(_filteredNames[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildNameCard(Map<String, dynamic> name) {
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
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    name['number'].toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  name['isFavorite'] as bool ? Icons.favorite : Icons.favorite_border,
                  color: name['isFavorite'] as bool ? Colors.red : AppColors.textSecondary,
                ),
                onPressed: () {
                  setState(() {
                    name['isFavorite'] = !(name['isFavorite'] as bool);
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            name['arabic'] as String,
            style: GoogleFonts.amiri(
              fontSize: 32,
              height: 1.5,
              color: AppColors.primaryGreen,
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 12),
          Text(
            name['transliteration'] as String,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              name['meaning'] as String,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

