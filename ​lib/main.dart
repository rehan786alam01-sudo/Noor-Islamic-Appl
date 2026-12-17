import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NoorIslamApp());
}

class NoorIslamApp extends StatelessWidget {
  const NoorIslamApp({super.key});

  static const Color bgDark = Color(0xFF071E18);
  static const Color cardDark = Color(0xFF0E2F26);
  static const Color cardElevated = Color(0xFF143D32);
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

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      HomeTabView(
        onOpenTab: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      const PrayersTabView(),
      const QuranTabView(),
      const DuaTabView(),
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
          onTap: (int index) {
            setState(() {
              _selectedIndex = index;
            });
          },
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

class HomeTabView extends StatelessWidget {
  final ValueChanged<int> onOpenTab;

  const HomeTabView({super.key, required this.onOpenTab});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Noor Islam',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Al-Kharj • Daily Guide',
                  style: TextStyle(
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
              child: const Row(
                children: <Widget>[
                  Icon(
                    Icons.star_rounded,
                    color: NoorIslamApp.goldAccent,
                    size: 18,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Daily 100',
                    style: TextStyle(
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
                  const Text(
                    'Next Prayer • Dhuhr',
                    style: TextStyle(
                      color: NoorIslamApp.emeraldAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  InkWell(
                    onTap: () => onOpenTab(1),
                    child: const Text(
                      'All Times →',
                      style: TextStyle(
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
              const Text(
                'Stay consistent with daily Salah & remembrance',
                style: TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Quick Access',
          style: TextStyle(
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
                title: 'Prayers',
                subtitle: 'Daily schedule',
                onTap: () => onOpenTab(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickCard(
                icon: Icons.menu_book_rounded,
                title: 'Quran',
                subtitle: 'Surah list',
                onTap: () => onOpenTab(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickCard(
                icon: Icons.volunteer_activism_rounded,
                title: 'Dua',
                subtitle: 'Daily supplications',
                onTap: () => onOpenTab(3),
              ),
            ),
          ],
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
          border: Border.all(color: const Color(0xFF1A4338)),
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
  const PrayersTabView({super.key});

  @override
  Widget build(BuildContext context) {
    const List<(String, String)> prayers = <(String, String)>[
      ('Fajr', '05:04 AM'),
      ('Sunrise', '06:24 AM'),
      ('Dhuhr', '11:47 AM'),
      ('Asr', '02:46 PM'),
      ('Maghrib', '05:10 PM'),
      ('Isha', '06:40 PM'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: prayers.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return const Text(
            'Prayer Times',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final (String name, String time) = prayers[index - 1];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1A4338)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                name,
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
  const QuranTabView({super.key});

  @override
  Widget build(BuildContext context) {
    const List<(String, String, String)> surahs = <(String, String, String)>[
      ('1', 'Al-Fatihah', 'الفاتحة'),
      ('2', 'Al-Baqarah', 'البقرة'),
      ('3', 'Ali \'Imran', 'آل عمران'),
      ('18', 'Al-Kahf', 'الكهف'),
      ('36', 'Ya-Sin', 'يس'),
      ('67', 'Al-Mulk', 'الملك'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: surahs.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return const Text(
            'Quran Surahs',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final (String num, String english, String arabic) = surahs[index - 1];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1A4338)),
          ),
          child: Row(
            children: <Widget>[
              CircleAvatar(
                radius: 16,
                backgroundColor: NoorIslamApp.cardElevated,
                child: Text(
                  num,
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
                  english,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
              ),
              Text(
                arabic,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.goldAccent,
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
  const DuaTabView({super.key});

  @override
  Widget build(BuildContext context) {
    const List<(String, String)> duas = <(String, String)>[
      ('Morning Remembrance', 'SubhanAllahi wa bihamdihi'),
      ('Before Entering Home', 'Bismillahi walajna wa bismillahi kharajna'),
      ('Seeking Guidance & Ease', 'Rabbana atina fid-dunya hasanatan'),
      ('Evening Protection', 'A\'udhu bikalimatillahit-tammati min sharri ma khalaq'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: duas.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return const Text(
            'Daily Duas',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: NoorIslamApp.textPrimary,
            ),
          );
        }
        final (String title, String transliteration) = duas[index - 1];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1A4338)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                transliteration,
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
