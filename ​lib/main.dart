import 'package:flutter/material.dart';
import 'data/islamic_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NoorIslamApp());
}

enum AppLanguage {
  urduInDevanagari,
  english,
}

class NoorIslamApp extends StatelessWidget {
  const NoorIslamApp({super.key});

  static const Color bgDark = Color(0xFF071E18);
  static const Color cardDark = Color(0xFF0E2F26);
  static const Color cardElevated = Color(0xFF143D32);
  static const Color borderDark = Color(0xFF1A4338);
  static const Color emeraldAccent = Color(0xFF10B981);
  static const Color goldAccent = Color(0xFFF59E0B);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noor Islam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        colorScheme: const ColorScheme.dark(
          primary: emeraldAccent,
          secondary: goldAccent,
          surface: cardDark,
        ),
      ),
      home: const MainShellScreen(),
    );
  }
}

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;
  AppLanguage _language = AppLanguage.urduInDevanagari;

  void _toggleLanguage(AppLanguage lang) {
    setState(() {
      _language = lang;
    });
  }

  void _openTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      HomeTabView(
        language: _language,
        onLanguageChanged: _toggleLanguage,
        onOpenTab: _openTab,
      ),
      PrayersTabView(language: _language),
      QuranTabView(language: _language),
      DuaTabView(language: _language),
    ];

    return Scaffold(
      body: SafeArea(
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF061813),
          border: Border(
            top: BorderSide(color: Color(0xFF163B30), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _openTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF061813),
          selectedItemColor: NoorIslamApp.emeraldAccent,
          unselectedItemColor: NoorIslamApp.textSecondary,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.access_time_filled_rounded),
              label: 'Prayers',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_rounded),
              label: 'Quran',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.volunteer_activism_rounded),
              label: 'Dua',
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageSwitchBar extends StatelessWidget {
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  const _LanguageSwitchBar({
    required this.language,
    required this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUrduHindi = language == AppLanguage.urduInDevanagari;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: NoorIslamApp.cardDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: NoorIslamApp.borderDark),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: InkWell(
              onTap: () => onLanguageChanged(AppLanguage.urduInDevanagari),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isUrduHindi
                      ? NoorIslamApp.emeraldAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  'उर्दू (हिंदी लिपि)',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isUrduHindi
                        ? const Color(0xFF051812)
                        : NoorIslamApp.textSecondary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: InkWell(
              onTap: () => onLanguageChanged(AppLanguage.english),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: !isUrduHindi
                      ? NoorIslamApp.emeraldAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  'English',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: !isUrduHindi
                        ? const Color(0xFF051812)
                        : NoorIslamApp.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeTabView extends StatelessWidget {
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;
  final ValueChanged<int> onOpenTab;

  const HomeTabView({
    super.key,
    required this.language,
    required this.onLanguageChanged,
    required this.onOpenTab,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUrduHindi = language == AppLanguage.urduInDevanagari;
    final DuaInfo featuredDua = IslamicData.duas.first;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Noor Islam',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isUrduHindi
                      ? 'अल-ख़र्ज • रोज़ाना रहनुमाई'
                      : 'Al-Kharj • Daily Guide',
                  style: const TextStyle(
                    fontSize: 13,
                    color: NoorIslamApp.textSecondary,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: NoorIslamApp.cardDark,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF1D4A3D)),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.star_rounded,
                    color: NoorIslamApp.goldAccent,
                    size: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isUrduHindi ? 'नूर पाक' : 'Noor',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: NoorIslamApp.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _LanguageSwitchBar(
          language: language,
          onLanguageChanged: onLanguageChanged,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: <Color>[Color(0xFF124637), Color(0xFF0A261E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF1F5C4A)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    isUrduHindi
                        ? 'अगली नमाज़ • ज़ुहर'
                        : 'Next Prayer • Dhuhr',
                    style: const TextStyle(
                      color: NoorIslamApp.emeraldAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  InkWell(
                    onTap: () => onOpenTab(1),
                    child: Text(
                      isUrduHindi ? 'सभी वक़्त →' : 'All Times →',
                      style: const TextStyle(
                        color: NoorIslamApp.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                '11:47 AM',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: NoorIslamApp.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isUrduHindi
                    ? 'पाबंदी से नमाज़ और ज़िक्र में लगे रहें'
                    : 'Stay consistent with daily Salah & remembrance',
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          isUrduHindi ? 'फ़ौरन खुलने वाले सेक्शन' : 'Quick Access',
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: _QuickCard(
                icon: Icons.access_time_filled_rounded,
                title: isUrduHindi ? 'नमाज़' : 'Prayers',
                subtitle: isUrduHindi ? 'नमाज़ के वक़्त' : 'Daily schedule',
                onTap: () => onOpenTab(1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickCard(
                icon: Icons.menu_book_rounded,
                title: isUrduHindi ? 'क़ुरआन' : 'Quran',
                subtitle: isUrduHindi ? 'सूरह व तर्जुमा' : 'Surah list',
                onTap: () => onOpenTab(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickCard(
                icon: Icons.volunteer_activism_rounded,
                title: isUrduHindi ? 'दुआ' : 'Dua',
                subtitle: isUrduHindi ? 'रोज़ की दुआएं' : 'Daily supplications',
                onTap: () => onOpenTab(3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: NoorIslamApp.borderDark),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                isUrduHindi
                    ? featuredDua.titleUrduInDevanagari
                    : featuredDua.titleEnglish,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.goldAccent,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                featuredDua.arabicText,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isUrduHindi
                    ? featuredDua.translationUrduInDevanagari
                    : featuredDua.translationEnglish,
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: NoorIslamApp.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: NoorIslamApp.borderDark),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, color: NoorIslamApp.emeraldAccent, size: 26),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: NoorIslamApp.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: NoorIslamApp.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrayersTabView extends StatelessWidget {
  final AppLanguage language;

  const PrayersTabView({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final bool isUrduHindi = language == AppLanguage.urduInDevanagari;

    const List<(String, String, String)> prayers = <(String, String, String)>[
      ('फ़ज़्र', 'Fajr', '05:04 AM'),
      ('तुलूअ (सूर्योदय)', 'Sunrise', '06:24 AM'),
      ('ज़ुहर', 'Dhuhr', '11:47 AM'),
      ('अस्र', 'Asr', '02:46 PM'),
      ('मग़रिब', 'Maghrib', '05:10 PM'),
      ('इशा', 'Isha', '06:40 PM'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: prayers.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Text(
            isUrduHindi ? 'नमाज़ के औक़ात' : 'Prayer Times',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final (String urduName, String engName, String time) = prayers[index - 1];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: NoorIslamApp.borderDark),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                isUrduHindi ? urduName : engName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.textPrimary,
                ),
              ),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.emeraldAccent,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class QuranTabView extends StatelessWidget {
  final AppLanguage language;

  const QuranTabView({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final bool isUrduHindi = language == AppLanguage.urduInDevanagari;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: IslamicData.surahs.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Text(
            isUrduHindi ? 'क़ुरआन मजीद — सूरह व तर्जुमा' : 'Quran Surahs',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final SurahInfo surah = IslamicData.surahs[index - 1];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: NoorIslamApp.borderDark),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: NoorIslamApp.cardElevated,
                    child: Text(
                      surah.number,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: NoorIslamApp.emeraldAccent,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isUrduHindi
                          ? surah.nameUrduInDevanagari
                          : surah.nameEnglish,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: NoorIslamApp.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    surah.nameArabic,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: NoorIslamApp.goldAccent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isUrduHindi
                    ? surah.meaningUrduInDevanagari
                    : surah.meaningEnglish,
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class DuaTabView extends StatelessWidget {
  final AppLanguage language;

  const DuaTabView({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final bool isUrduHindi = language == AppLanguage.urduInDevanagari;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: IslamicData.duas.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Text(
            isUrduHindi ? 'रोज़मर्रा की दुआएं' : 'Daily Duas',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final DuaInfo dua = IslamicData.duas[index - 1];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: NoorIslamApp.borderDark),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                isUrduHindi ? dua.titleUrduInDevanagari : dua.titleEnglish,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.goldAccent,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                dua.arabicText,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isUrduHindi
                    ? dua.translationUrduInDevanagari
                    : dua.translationEnglish,
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.emeraldAccent,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
