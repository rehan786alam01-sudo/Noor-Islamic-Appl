import 'package:flutter/material.dart';
import 'models/lesson_item.dart';
import 'registry/lesson_registry.dart';
import 'screens/lesson_player_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _bootstrapRegistry();
  runApp(const NoorMuslimApp());
}

void _bootstrapRegistry() {
  if (LessonRegistry.categories.isNotEmpty) return;

  const List<LessonCategoryInfo> initialCategories = <LessonCategoryInfo>[
    LessonCategoryInfo(
      key: 'qaida_qawaid',
      titleHindi: 'क़ायदा व क़वायद',
      titleEnglish: 'Qaida & Qawaid',
      subtitleHindi: 'ज़बर, ज़ेर, पेश, तशदीद, मश्क़ व रस्मुल ख़त',
      subtitleEnglish: 'Harakat, Tashdeed, Mashq & Rasmul Khat',
    ),
    LessonCategoryInfo(
      key: 'kalimat_islam',
      titleHindi: 'कलिमाते इस्लाम',
      titleEnglish: 'Kalimahs of Islam',
      subtitleHindi: 'तय्यब, शहादत, तमजीद, तौहीद, इस्तिग़फ़ार व रद्दे कुफ़्र',
      subtitleEnglish:
          'Tayyab, Shahadat, Tamjeed, Tawheed, Istighfar & Radde Kufr',
    ),
    LessonCategoryInfo(
      key: 'namaz_surah',
      titleHindi: 'नमाज़ व सूरह',
      titleEnglish: 'Salah / Namaz & Surahs',
      subtitleHindi: 'सना, रुकूअ-सुजूद, अत्तहियात, दुरूद, दुआ, क़ुनूत व सूरह',
      subtitleEnglish:
          'Sana, Ruku-Sujud, Tashahhud, Durood, Dua, Qunoot & Surahs',
    ),
  ];

  for (final LessonCategoryInfo category in initialCategories) {
    LessonRegistry.registerCategory(category, const <LessonItem>[]);
  }
}

class NoorMuslimApp extends StatefulWidget {
  const NoorMuslimApp({super.key});

  @override
  State<NoorMuslimApp> createState() => _NoorMuslimAppState();
}

class _NoorMuslimAppState extends State<NoorMuslimApp> {
  bool _useHindi = true;

  void _toggleLanguage() {
    setState(() {
      _useHindi = !_useHindi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noor Muslim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F5132)),
        useMaterial3: true,
      ),
      home: HomeScreen(
        useHindi: _useHindi,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final bool useHindi;
  final VoidCallback onToggleLanguage;

  const HomeScreen({
    super.key,
    required this.useHindi,
    required this.onToggleLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final List<LessonCategoryInfo> categories = LessonRegistry.categories;

    return Scaffold(
      appBar: AppBar(
        title: Text(useHindi ? 'नूर मुस्लिम' : 'Noor Muslim'),
        actions: <Widget>[
          TextButton.icon(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.translate),
            label: Text(useHindi ? 'EN' : 'हिन्दी'),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(height: 12),
        itemBuilder: (BuildContext context, int index) {
          final LessonCategoryInfo cat = categories[index];
          final int lessonCount = LessonRegistry.getLessons(cat.key).length;

          return Card(
            elevation: 1,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(
                useHindi ? cat.titleHindi : cat.titleEnglish,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                useHindi
                    ? '${cat.subtitleHindi} • $lessonCount लेसन'
                    : '${cat.subtitleEnglish} • $lessonCount lessons',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CategoryLessonsScreen(
                      category: cat,
                      useHindi: useHindi,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class CategoryLessonsScreen extends StatelessWidget {
  final LessonCategoryInfo category;
  final bool useHindi;

  const CategoryLessonsScreen({
    super.key,
    required this.category,
    required this.useHindi,
  });

  @override
  Widget build(BuildContext context) {
    final List<LessonItem> lessons = LessonRegistry.getLessons(category.key);

    return Scaffold(
      appBar: AppBar(
        title: Text(useHindi ? category.titleHindi : category.titleEnglish),
      ),
      body: lessons.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  useHindi
                      ? 'इस श्रेणी में अभी लेसन जोड़े जाने हैं।'
                      : 'Lessons are yet to be added in this category.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: lessons.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int index) {
                final LessonItem lesson = lessons[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(
                      useHindi ? lesson.titleHindi : lesson.titleEnglish,
                    ),
                    subtitle: Text(
                      useHindi
                          ? lesson.transliterationHindi
                          : lesson.transliterationEnglish,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.play_circle_outline),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LessonPlayerScreen(
                            lesson: lesson,
                            useHindi: useHindi,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
