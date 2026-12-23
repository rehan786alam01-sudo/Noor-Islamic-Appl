
import 'dart:async';

import 'package:flutter/material.dart';

import 'ads/rewarded/rewarded_ad_button.dart';
import 'data/data_registry.dart';
import 'games/memory_game_screen.dart';
import 'models/lesson_item.dart';
import 'registry/lesson_registry.dart';
import 'screens/lesson_player_screen.dart';
import 'services/ad_service.dart';
import 'theme/noor_colors.dart';
import 'widgets/banner_ad_widget.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  _initializeApp();

  runApp(const NoorMuslimApp());
}

void _initializeApp() {
  try {
    _bootstrapRegistry();
    debugPrint('Noor Muslim: Registry initialized successfully.');
  } catch (error, stackTrace) {
    debugPrint('Noor Muslim Registry Error: $error');
    debugPrintStack(stackTrace: stackTrace);
  }
}

// --------------------------------------------------
// LESSON REGISTRY INITIALIZATION
// --------------------------------------------------

void _bootstrapRegistry() {
  if (LessonRegistry.categories.isNotEmpty) {
    return;
  }

  const List<LessonCategoryInfo> categories = [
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

  final Map<String, List<LessonItem>> lessonGroups = {
    'qaida_qawaid': <LessonItem>[],
    'kalimat_islam': <LessonItem>[],
    'namaz_surah': <LessonItem>[],
  };

  for (final LessonRegistryEntry entry in NoorDataRegistry.entries) {
    final String categoryKey;

    if (entry.id.startsWith('namaz_')) {
      categoryKey = 'namaz_surah';
    } else if (entry.id.startsWith('kalima_')) {
      categoryKey = 'kalimat_islam';
    } else {
      categoryKey = 'qaida_qawaid';
    }

    final LessonItem item = LessonItem(
      id: entry.id,
      category: categoryKey,
      titleHindi: entry.className,
      titleEnglish: entry.className,
      extra: <String, dynamic>{
        'filePath': entry.filePath,
        'accessor': entry.accessor,
      },
    );

    lessonGroups[categoryKey]!.add(item);
  }

  for (final LessonCategoryInfo category in categories) {
    LessonRegistry.registerCategory(
      category,
      lessonGroups[category.key] ?? <LessonItem>[],
    );
  }

  debugPrint(
    'Noor Muslim: ${NoorDataRegistry.entries.length} lessons registered.',
  );
}

// --------------------------------------------------
// MAIN APP
// --------------------------------------------------

class NoorMuslimApp extends StatefulWidget {
  const NoorMuslimApp({super.key});

  @override
  State<NoorMuslimApp> createState() => _NoorMuslimAppState();
}

class _NoorMuslimAppState extends State<NoorMuslimApp> {
  bool _useHindi = true;

  final AdService _adService = AdService();

  @override
  void initState() {
    super.initState();

    _initializeAds();
  }

  void _initializeAds() {
    unawaited(
      Future<void>.sync(() => _adService.initialize()).catchError(
        (Object error, StackTrace stackTrace) {
          debugPrint('Noor Muslim Ads Initialization Error: $error');
          debugPrintStack(stackTrace: stackTrace);
        },
      ),
    );
  }

  void _toggleLanguage() {
    setState(() {
      _useHindi = !_useHindi;
    });
  }

  @override
  void dispose() {
    _adService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: NoorColors.badgeTeal,
      surface: NoorColors.paperCream,
      onSurface: NoorColors.inkDark,
      primary: NoorColors.badgeTeal,
      secondary: NoorColors.accentGold,
    );

    return MaterialApp(
      title: 'Noor Muslim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        scaffoldBackgroundColor: NoorColors.paperCream,
        appBarTheme: const AppBarTheme(
          backgroundColor: NoorColors.headerMint,
          foregroundColor: NoorColors.inkDark,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: NoorColors.softCardCream,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: NoorColors.accentGold.withValues(alpha: 0.35),
            ),
          ),
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        useHindi: _useHindi,
        onToggleLanguage: _toggleLanguage,
        adService: _adService,
      ),
    );
  }
}

// --------------------------------------------------
// HOME SCREEN
// --------------------------------------------------

class HomeScreen extends StatelessWidget {
  final bool useHindi;
  final VoidCallback onToggleLanguage;
  final AdService adService;

  const HomeScreen({
    super.key,
    required this.useHindi,
    required this.onToggleLanguage,
    required this.adService,
  });

  @override
  Widget build(BuildContext context) {
    final List<LessonCategoryInfo> categories =
        LessonRegistry.categories;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          useHindi ? 'नूर मुस्लिम' : 'Noor Muslim',
        ),
        actions: [
          TextButton.icon(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.translate),
            label: Text(
              useHindi ? 'EN' : 'हिन्दी',
            ),
            style: TextButton.styleFrom(
              foregroundColor: NoorColors.inkDark,
            ),
          ),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: BannerAdWidget(
            adService: adService,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (int i = 0; i < categories.length; i++) ...[
            _CategoryCard(
              index: i,
              category: categories[i],
              useHindi: useHindi,
            ),
            const SizedBox(height: 12),
          ],

          const SizedBox(height: 8),

          // MEMORY GAME

          Card(
            elevation: 2,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              leading: const CircleAvatar(
                backgroundColor: NoorColors.accentGold,
                foregroundColor: NoorColors.inkDark,
                child: Icon(Icons.extension),
              ),
              title: Text(
                useHindi ? 'मेमोरी गेम' : 'Memory Game',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: NoorColors.inkDark,
                ),
              ),
              subtitle: Text(
                useHindi
                    ? 'अरबी अक्षरों की याददाश्त गेम • अलग सेक्शन'
                    : 'Arabic letters matching game • Separate section',
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: NoorColors.badgeTeal,
              ),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const MemoryGameScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 14),

          // REWARDED AD

          RewardedAdButton(
            adService: adService,
            label: useHindi
                ? 'Rewarded Ad देखें'
                : 'Watch Rewarded Ad',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// CATEGORY CARD
// --------------------------------------------------

class _CategoryCard extends StatelessWidget {
  final int index;
  final LessonCategoryInfo category;
  final bool useHindi;

  const _CategoryCard({
    required this.index,
    required this.category,
    required this.useHindi,
  });

  @override
  Widget build(BuildContext context) {
    final int lessonCount =
        LessonRegistry.getLessons(category.key).length;

    return Card(
      elevation: 1,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),

        leading: CircleAvatar(
          backgroundColor: NoorColors.badgeTeal,
          foregroundColor: NoorColors.paperCream,
          child: Text('${index + 1}'),
        ),

        title: Text(
          useHindi
              ? category.titleHindi
              : category.titleEnglish,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: NoorColors.inkDark,
          ),
        ),

        subtitle: Text(
          useHindi
              ? '${category.subtitleHindi} • $lessonCount लेसन'
              : '${category.subtitleEnglish} • $lessonCount lessons',
        ),

        trailing: const Icon(
          Icons.chevron_right,
          color: NoorColors.badgeTeal,
        ),

        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CategoryLessonsScreen(
                category: category,
                useHindi: useHindi,
              ),
            ),
          );
        },
      ),
    );
  }
}
