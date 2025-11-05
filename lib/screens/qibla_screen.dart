import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  double _currentHeading = 0.0; // Mock heading - will use compass data later

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qibla Direction'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Compass Section
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: _buildCompass(),
                  ),
                ),
              ),
            ),
            
            // Information Section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    icon: Icons.location_on,
                    title: 'Your Location',
                    value: 'Loading...',
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    icon: Icons.explore,
                    title: 'Qibla Direction',
                    value: '${_currentHeading.toStringAsFixed(1)}°',
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    icon: Icons.navigation,
                    title: 'Distance to Kaaba',
                    value: '3,456 km',
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Will implement compass calibration
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Calibrate Compass'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompass() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer circle with degree markings
        CustomPaint(
          painter: CompassPainter(heading: _currentHeading),
          child: const SizedBox.expand(),
        ),
        
        // Qibla direction indicator
        Transform.rotate(
          angle: math.pi * _currentHeading / 180,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryGreen,
                      AppColors.primaryGreen.withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryGreen.withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.navigation,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          ),
        ),
        
        // Center indicator
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.accentRed,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primaryGreen, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompassPainter extends CustomPainter {
  final double heading;

  CompassPainter({required this.heading});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    final paint = Paint()
      ..color = AppColors.cardColor
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = AppColors.primaryGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    
    // Draw compass circle
    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(center, radius, borderPaint);
    
    // Draw degree markings
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );
    
    for (int i = 0; i < 360; i += 30) {
      final angle = (i - heading) * math.pi / 180;
      final start = Offset(
        center.dx + (radius - 20) * math.cos(angle),
        center.dy + (radius - 20) * math.sin(angle),
      );
      final end = Offset(
        center.dx + (radius - 10) * math.cos(angle),
        center.dy + (radius - 10) * math.sin(angle),
      );
      
      final linePaint = Paint()
        ..color = i == 0 ? AppColors.accentRed : AppColors.textSecondary
        ..strokeWidth = i == 0 ? 2 : 1;
      
      canvas.drawLine(start, end, linePaint);
      
      // Draw cardinal directions
      if (i % 90 == 0) {
        final labels = ['N', 'E', 'S', 'W'];
        final label = labels[i ~/ 90];
        textPainter.text = TextSpan(
          text: label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: i == 0 ? AppColors.accentRed : AppColors.textPrimary,
          ),
        );
        textPainter.layout();
        
        final labelOffset = Offset(
          center.dx + (radius - 35) * math.cos(angle) - textPainter.width / 2,
          center.dy + (radius - 35) * math.sin(angle) - textPainter.height / 2,
        );
        textPainter.paint(canvas, labelOffset);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



