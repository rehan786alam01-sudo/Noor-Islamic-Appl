import 'package:flutter/material.dart';
import 'models/lesson_item.dart';
import 'registry/lesson_registry.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _bootstrapRegistry();
  runApp(const NoorMuslimApp());
}

void _bootstrapRegistry() {
  if (LessonRegistry.categories.isNotEmpty) return;

  // यहाँ आगे चरण-दर-चरण आपकी डेटा फ़ाइलों के आइटम रजिस्टर होते जाएँगे
  LessonRegistry.registerCategory(
    const LessonCategoryInfo(
      key: 'qaida_qawaid',
      titleHindi: 'क़ायदा व क़वायद',
      titleEnglish: 'Qaida & Qawaid',
      subtitleHindi: 'ज़बर, ज़ेर, पेश, तशदीद, मश्क़ व रस्मुल ख़त',
      subtitleEnglish: 'Harakat, Tashdeed, Mashq & Rasmul Khat',
    ),
    const <LessonItem>[],
  );

  LessonRegistry.registerCategory(
    const LessonCategoryInfo(
      key: 'kalimat_islam',
      titleHindi: 'कलिमाते इस्लाम',
      titleEnglish: 'Kalimahs of Islam',
      subtitleHindi: 'तय्यब, शहादत, तमजीद, तौहीद, इस्तिग़फ़ार व रद्दे कुफ़्र',
      subtitleEnglish: 'Tayyab, Shahadat, Tamjeed, Tawheed, Istighfar & Radde Kufr',
    ),
    const <LessonItem>[],
  );

  LessonRegistry.registerCategory(
    const LessonCategoryInfo(
      key: 'namaz_surah',
      titleHindi: 'नमाज़ व सूरह',
      titleEnglish: 'Salah / Namaz & Surahs',
      subtitleHindi: 'सना, रुकूअ-सुजूद, अत्तहियात, दुरूद, दुआ, क़ुनूत व सूरह',
      subtitleEnglish: 'Sana, Ruku-Sujud, Tashahhud, Durood, Dua, Qunoot & Surahs',
    ),
    const <LessonItem>[],
  );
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
    final categories = LessonRegistry.categories;

    return Scaffold(
      appBar: AppBar(
        title: Text(useHindi ? 'नूर मुस्लिम' : 'Noor Muslim'),
        actions: [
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
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final lessonCount = LessonRegistry.getLessons(cat.key).length;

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
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      useHindi
                          ? '${cat.titleHindi} स्क्रीन अगले चरण में खुलेगी'
                          : '${cat.titleEnglish} screen will open in the next step',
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
