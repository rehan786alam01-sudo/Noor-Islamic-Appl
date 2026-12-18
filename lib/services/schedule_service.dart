import 'package:flutter/foundation.dart';

class PracticeScheduleEntry {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String categoryKey;
  final int hour;
  final int minute;
  final List<int> activeWeekdays; // 1 = Monday .. 7 = Sunday
  final int dailyTargetMinutes;
  final bool isEnabled;

  const PracticeScheduleEntry({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.categoryKey,
    required this.hour,
    required this.minute,
    this.activeWeekdays = const [1, 2, 3, 4, 5, 6, 7],
    this.dailyTargetMinutes = 15,
    this.isEnabled = true,
  });

  String get formattedTime {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  PracticeScheduleEntry copyWith({
    String? id,
    String? titleHindi,
    String? titleEnglish,
    String? categoryKey,
    int? hour,
    int? minute,
    List<int>? activeWeekdays,
    int? dailyTargetMinutes,
    bool? isEnabled,
  }) {
    return PracticeScheduleEntry(
      id: id ?? this.id,
      titleHindi: titleHindi ?? this.titleHindi,
      titleEnglish: titleEnglish ?? this.titleEnglish,
      categoryKey: categoryKey ?? this.categoryKey,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      activeWeekdays: activeWeekdays ?? this.activeWeekdays,
      dailyTargetMinutes: dailyTargetMinutes ?? this.dailyTargetMinutes,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

class ScheduleService extends ChangeNotifier {
  final List<PracticeScheduleEntry> _schedules = [
    const PracticeScheduleEntry(
      id: 'default_qaida',
      titleHindi: 'क़ायदा व मश्क़ अभ्यास',
      titleEnglish: 'Qaida & Mashq Practice',
      categoryKey: 'qaida_qawaid',
      hour: 6,
      minute: 30,
      dailyTargetMinutes: 15,
      isEnabled: true,
    ),
    const PracticeScheduleEntry(
      id: 'default_namaz_surah',
      titleHindi: 'नमाज़, दुआ व सूरह हिफ़्ज़',
      titleEnglish: 'Salah, Dua & Surah Revision',
      categoryKey: 'namaz_surah',
      hour: 20,
      minute: 0,
      dailyTargetMinutes: 20,
      isEnabled: true,
    ),
  ];

  List<PracticeScheduleEntry> get schedules => List.unmodifiable(_schedules);

  int get totalDailyTargetMinutes {
    int total = 0;
    for (final entry in _schedules) {
      if (entry.isEnabled) {
        total += entry.dailyTargetMinutes;
      }
    }
    return total;
  }

  void addSchedule(PracticeScheduleEntry entry) {
    final index = _schedules.indexWhere((e) => e.id == entry.id);
    if (index >= 0) {
      _schedules[index] = entry;
    } else {
      _schedules.add(entry);
    }
    notifyListeners();
  }

  void toggleScheduleEnabled(String id, bool enabled) {
    final index = _schedules.indexWhere((e) => e.id == id);
    if (index < 0) return;
    _schedules[index] = _schedules[index].copyWith(isEnabled: enabled);
    notifyListeners();
  }

  void removeSchedule(String id) {
    _schedules.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
