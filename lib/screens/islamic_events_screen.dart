import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class IslamicEventsScreen extends StatefulWidget {
  const IslamicEventsScreen({super.key});

  @override
  State<IslamicEventsScreen> createState() => _IslamicEventsScreenState();
}

class _IslamicEventsScreenState extends State<IslamicEventsScreen> {
  String _selectedFilter = 'All';

  final List<String> filters = ['All', 'This Month', 'Upcoming', 'Holidays'];

  final List<Map<String, dynamic>> _events = [
    {
      'title': 'Laylat al-Qadr',
      'date': DateTime(2025, 9, 5),
      'hijriDate': '27 Ramadan, 1446',
      'type': 'Special',
      'description': 'The Night of Power, one of the holiest nights in Islam',
      'color': AppColors.accentPurple,
    },
    {
      'title': 'Eid al-Fitr',
      'date': DateTime(2025, 9, 10),
      'hijriDate': '1 Shawwal, 1446',
      'type': 'Holiday',
      'description': 'Festival of Breaking the Fast',
      'color': AppColors.accentOrange,
    },
    {
      'title': 'Hajj',
      'date': DateTime(2025, 9, 15),
      'hijriDate': '8 Dhul-Hijjah, 1446',
      'type': 'Pilgrimage',
      'description': 'The annual pilgrimage to Mecca',
      'color': AppColors.primaryGreen,
    },
    {
      'title': 'Eid al-Adha',
      'date': DateTime(2025, 9, 18),
      'hijriDate': '10 Dhul-Hijjah, 1446',
      'type': 'Holiday',
      'description': 'Festival of Sacrifice',
      'color': AppColors.accentOrange,
    },
    {
      'title': 'Ramadan Starts',
      'date': DateTime(2025, 3, 1),
      'hijriDate': '1 Ramadan, 1446',
      'type': 'Month',
      'description': 'The holy month of fasting begins',
      'color': AppColors.primaryGreen,
    },
  ];

  List<Map<String, dynamic>> get _filteredEvents {
    final now = DateTime.now();
    switch (_selectedFilter) {
      case 'This Month':
        return _events.where((event) {
          final eventDate = event['date'] as DateTime;
          return eventDate.month == now.month && eventDate.year == now.year;
        }).toList();
      case 'Upcoming':
        return _events.where((event) {
          final eventDate = event['date'] as DateTime;
          return eventDate.isAfter(now);
        }).toList();
      case 'Holidays':
        return _events.where((event) => event['type'] == 'Holiday').toList();
      default:
        return _events;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Islamic Events'),
      ),
      body: Column(
        children: [
          // Filters
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: AppColors.cardColor,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final filter = filters[index];
                final isSelected = _selectedFilter == filter;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilter = filter;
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
                        filter,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Events List
          Expanded(
            child: _filteredEvents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No events found',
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
                    itemCount: _filteredEvents.length,
                    itemBuilder: (context, index) {
                      return _buildEventCard(_filteredEvents[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    final date = event['date'] as DateTime;
    final color = event['color'] as Color;
    final isPast = date.isBefore(DateTime.now());

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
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
            children: [
              Container(
                width: 4,
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event['title'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            event['type'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          DateFormat('EEEE, MMMM d, y').format(date),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          event['hijriDate'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              event['description'] as String,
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

