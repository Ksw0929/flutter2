import 'package:shared_preferences/shared_preferences.dart';

class StudyData {
  // 🧠 전체 누적 공부 시간 (분)
  static int totalStudyMinutes = 0;

  // 📊 주간 공부 기록
  static List<int> weeklyMinutes = List.filled(7, 0);

  // ⭐ 레벨 시스템
  static int level = 1;
  static int currentXp = 0;
  static int gems = 0; // 레벨업 보상

  // 🧩 다음 레벨까지 필요한 XP 계산
  static int get requiredXp => 100 + (level - 1) * 20;

  // 📌 저장된 마지막 저장 요일
  static int lastSavedWeekday = DateTime.now().weekday;

  // 🚀 데이터 로드
  static Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    totalStudyMinutes = prefs.getInt("totalMinutes") ?? 0;
    currentXp = prefs.getInt("currentXp") ?? 0;
    level = prefs.getInt("level") ?? 1;
    gems = prefs.getInt("gems") ?? 0;

    lastSavedWeekday = prefs.getInt("lastWeekday") ?? DateTime.now().weekday;

    weeklyMinutes = prefs.getStringList("weeklyMinutes")?.map(int.parse).toList()
        ?? List.filled(7, 0);
  }

  // 💾 저장 기능
  static Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt("totalMinutes", totalStudyMinutes);
    await prefs.setInt("currentXp", currentXp);
    await prefs.setInt("level", level);
    await prefs.setInt("gems", gems);
    await prefs.setInt("lastWeekday", lastSavedWeekday);

    await prefs.setStringList("weeklyMinutes",
      weeklyMinutes.map((e) => e.toString()).toList());
  }

  // 📌 주간 데이터 초기화 (주 바뀌면 실행)
  static Future<void> checkWeeklyReset() async {
    int today = DateTime.now().weekday;

    if (today < lastSavedWeekday) {
      weeklyMinutes = List.filled(7, 0);
    }

    lastSavedWeekday = today;
    saveData();
  }

  // 🕒 공부 시간 기록
  static Future<void> addStudyMinutes(int minutes) async {
    totalStudyMinutes += minutes;

    int todayIndex = DateTime.now().weekday - 1;
    weeklyMinutes[todayIndex] += minutes;

    await saveData();
  }

  // ⭐ XP 증가 및 레벨업
  static Future<void> addXp(int xp) async {
    currentXp += xp;

    while (currentXp >= requiredXp) {
      currentXp -= requiredXp;
      level++;
      gems += 10; // 레벨업 보상 지급
    }

    await saveData();
  }

  // 🔥 배지 시스템
  static String getBadge() {
    if (level >= 20) return "정원";
    if (level >= 10) return "나무";
    if (level >= 5) return "새싹";
    return "씨앗";
  }
}