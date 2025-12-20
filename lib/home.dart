import 'package:flutter/material.dart';
import 'timer.dart';
import 'stats_page.dart';
import 'level_page.dart';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';

class FocusUpHome extends StatelessWidget {
  const FocusUpHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE2B7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCE2B7),
        elevation: 1,
        centerTitle: true,
        title: const Text(
          'FocusUp App',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Badge + Text Row
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '오늘도 열심히!',
                    style: GoogleFonts.permanentMarker( // 그래피티/손글씨 느낌
                      fontSize: 28,
                      color: const Color.fromARGB(255, 47, 174, 202),
                      shadows: [
                        Shadow(
                          offset: Offset(3, 3),
                          blurRadius: 5,
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                Icon(
                  Icons.emoji_events,
                  size: 40,
                  color: Colors.amber,
                ),
              ],
            ),

            const SizedBox(height: 40),

            // 4 buttons grid
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: [
                  _HomeIconButton(
                    icon: Icons.timer,
                    label: '타이머',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TimerPage(),
                        ),
                      );
                    },
                  ),
                  _HomeIconButton(
                    icon: Icons.bar_chart,
                    label: '통계',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const StatsPage(),
                        ),
                      );
                    },
                  ),
                  _HomeIconButton(
                    icon: Icons.military_tech,
                    label: '레벨',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LevelPage(),
                        ),
                      );
                    },
                  ),
                  _HomeIconButton(
                    icon: Icons.logout,
                    label: '종료',
                    onTap: () {
                      exit(0);   // 앱 강제 종료
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HomeIconButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF3A4D39),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 55, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}