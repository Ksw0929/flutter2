import 'package:flutter/material.dart';
import 'study_data.dart';

class LevelPage extends StatelessWidget {
  const LevelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final int level = StudyData.level;
    final int currentXp = StudyData.currentXp;
    final int requiredXp = StudyData.requiredXp;
    final int remainXp = requiredXp - currentXp;

    final double progress = currentXp / requiredXp;

    return Scaffold(
      backgroundColor: const Color(0xFFDCE2B7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCE2B7),
        elevation: 0,
        title: const Text('내 레벨'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🏆 레벨 표시
            Text(
              'Lv. $level',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              getLevelTitle(level),
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 40),

            // ⭐ XP 게이지
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'XP',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 14,
                backgroundColor: Colors.black.withOpacity(0.1),
                valueColor: const AlwaysStoppedAnimation(
                  Color(0xFF3A4D39),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '$currentXp / $requiredXp XP',
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 20),

            // 🔥 다음 레벨 정보
            Text(
              '다음 레벨까지 $remainXp XP 남았어요!',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 40),

            // ⏱️ 총 집중 시간
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    '총 집중 시간',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatTotalTime(StudyData.totalStudyMinutes),
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🎖️ 레벨 칭호
  String getLevelTitle(int level) {
    if (level < 3) return '집중 새싹 🌱';
    if (level < 5) return '루틴 초보 📘';
    if (level < 10) return '집중 중독자 🔥';
    return '시간 지배자 👑';
  }

  // ⏱️ 총 시간 포맷
  String formatTotalTime(int minutes) {
    final int h = minutes ~/ 60;
    final int m = minutes % 60;
    return '$h시간 $m분';
  }
}