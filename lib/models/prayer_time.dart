class PrayerTime {
  final String name;
  final String time;
  final String arabicName;
  final bool isNext;
  
  PrayerTime({
    required this.name,
    required this.time,
    required this.arabicName,
    this.isNext = false,
  });
}



