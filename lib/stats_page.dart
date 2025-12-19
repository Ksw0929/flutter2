import 'package:flutter/material.dart';
import 'study_data.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  final List<String> days = ['월', '화', '수', '목', '금', '토', '일'];

  @override
  Widget build(BuildContext context) {
    StudyData.checkWeeklyReset(); // ← 주간 리셋 자동 체크

    return Scaffold(
      backgroundColor: const Color(0xFFDCE2B7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCE2B7),
        title: const Text('주간 집중 시간'),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(7, (index) {
                  int minutes = StudyData.weeklyMinutes[index];

                  const double maxHeight = 200;   // 막대 최대 높이
                  const int maxMinutes = 30;      // 기준 30분
                  double barHeight;

                  if (minutes == 0) {
                    barHeight = 0;
                  } else {
                    double ratio = minutes / maxMinutes;
                    double adjustedRatio = (ratio * 2 / 3) + (1 / 3);

                    barHeight = (adjustedRatio * maxHeight).clamp(
                      maxHeight / 3, maxHeight);
                  }

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${minutes}분'),
                      const SizedBox(height: 6),
                      Container(
                        width: 26,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: Colors.green[700],
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(days[index]),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}