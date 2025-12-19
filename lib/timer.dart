import 'dart:async';
import 'package:flutter/material.dart';
import 'study_data.dart';


class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int totalSeconds = 25 * 60; // 기본 25분
  late int seconds;
  bool isRunning = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    seconds = totalSeconds;
  }

  void startTimer() {
  timer?.cancel(); // ✅ 기존 타이머 정리

  setState(() {
    isRunning = true;
  });

  timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (seconds > 0) {
      setState(() {
        seconds--;
      });
    } else {
      timer.cancel();
      setState(() {
        isRunning = false;
      });
      showFinishDialog(); // ✅ 여기서 확실히 호출됨
    }
  });
}

  void stopTimer() {
    timer?.cancel();
    setState(() {
      isRunning = false;
    });
  }

  // ✅ 리셋
  void resetTimer() {
    stopTimer();
    setState(() {
      seconds = totalSeconds;
    });
  }

  // ✅ 25분 / 50분 변경
  void setTime(int minutes) {
    stopTimer();
    setState(() {
      totalSeconds = minutes * 60;
      seconds = totalSeconds;
    });
  }
  void setDemoTime() {
    stopTimer();
    setState(() {
      totalSeconds = 15; // 🔥 시연용 15초
      seconds = totalSeconds;
    });
  }

  // ✅ 종료 알림 팝업
void showFinishDialog() {
  int studiedMinutes;

  if (totalSeconds <= 60) {
    studiedMinutes = 1; // 시연 보정
  } else {
    studiedMinutes = totalSeconds ~/ 60;
  }

  int gainedXp = studiedMinutes * 5;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('집중 완료! 🎉'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$studiedMinutes분 집중 성공!'),
          const SizedBox(height: 8),
          Text('XP +$gainedXp 🔥'),
        ],
      ),
      actions: [
        // ✅ 확인 → 홈으로
        TextButton(
          onPressed: () {
            StudyData.addStudyMinutes(studiedMinutes);
            StudyData.addXp(gainedXp);

            Navigator.pop(context);
            Navigator.pop(context); // TimerPage 종료 → Home
          },
          child: const Text('확인'),
        ),

        // 📊 통계로 이동
        TextButton(
          onPressed: () {
            StudyData.addStudyMinutes(studiedMinutes);
            StudyData.addXp(gainedXp);

            Navigator.pop(context);
            Navigator.pushNamed(context, '/stats');
          },
          child: const Text('통계 보기'),
        ),

        // 🏆 레벨 확인
        TextButton(
          onPressed: () {
            StudyData.addStudyMinutes(studiedMinutes);
            StudyData.addXp(gainedXp);

            Navigator.pop(context);
            Navigator.pushNamed(context, '/level');
          },
          child: const Text('내 레벨 확인'),
        ),
      ],
    ),
  );
}

  double get progress => seconds / totalSeconds;

  String formatTime(int seconds) {
    final min = seconds ~/ 60;
    final sec = seconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE2B7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCE2B7),
        title: const Text('집중 타이머'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ 25분 / 50분 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setTime(25),
                  child: const Text('25분'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => setTime(50),
                  child: const Text('50분'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: setDemoTime, // 🔥
                  child: const Text('시연'),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // ✅ 원형 타이머
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 240,
                  height: 240,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 12,
                    backgroundColor: Colors.black.withOpacity(0.1),
                    valueColor: const AlwaysStoppedAnimation(
                      Color(0xFF3A4D39),
                    ),
                  ),
                ),
                Text(
                  formatTime(seconds),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // ✅ 재생 / 리셋 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: const Color(0xFF3A4D39),
                  child: Icon(isRunning ? Icons.pause : Icons.play_arrow),
                  onPressed: () {
                    if (isRunning) {
                      stopTimer();
                    } else {
                      startTimer(); // ✅ setState 여기서 안 함
                    }
                  },
                ),
                const SizedBox(width: 20),
                FloatingActionButton(
                  backgroundColor: Colors.grey,
                  child: const Icon(Icons.refresh),
                  onPressed: resetTimer,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
