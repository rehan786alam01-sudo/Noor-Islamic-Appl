import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'data/islamic_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NoorIslamApp());
}

enum AppLanguage {
  urduInDevanagari,
  english,
}

class AdIds {
  static const String bannerId = 'ca-app-pub-6984446578790528/7506350574';
  static const String interstitialId =
      'ca-app-pub-6984446578790528/3962003026';
  static const String rewardedId =
      'ca-app-pub-6984446578790528/6013451293';
}

class SalahStep {
  final String titleUrdu;
  final String titleEnglish;
  final String actionUrdu;
  final String actionEnglish;
  final String arabic;
  final String translationUrdu;
  final String translationEnglish;

  const SalahStep({
    required this.titleUrdu,
    required this.titleEnglish,
    required this.actionUrdu,
    required this.actionEnglish,
    required this.arabic,
    required this.translationUrdu,
    required this.translationEnglish,
  });
}

class NoorIslamApp extends StatelessWidget {
  const NoorIslamApp({super.key});

  static const Color bgDark = Color(0xFF0B3B2E);
  static const Color cardDark = Color(0xFF135240);
  static const Color cardElevated = Color(0xFF1A6650);
  static const Color borderDark = Color(0xFF237A60);
  static const Color emeraldAccent = Color(0xFF22C55E);
  static const Color goldAccent = Color(0xFFFBBF24);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFD1FAE5);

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

  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  int _tabSwitchCount = 0;

  @override
  void initState() {
    super.initState();
    _initAds();
  }

  Future<void> _initAds() async {
    await MobileAds.instance.initialize();
    _loadBannerAd();
    _loadInterstitialAd();
    _loadRewardedAd();
  }

  void _loadBannerAd() {
    final BannerAd banner = BannerAd(
      adUnitId: AdIds.bannerId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          if (mounted) {
            setState(() {
              _bannerAd = ad as BannerAd;
              _isBannerLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _bannerAd = null;
              _isBannerLoaded = false;
            });
          }
        },
      ),
    );
    banner.load();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdIds.interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: AdIds.rewardedId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          _rewardedAd = null;
        },
      ),
    );
  }

  void _showRewardedAd() {
    final bool isUrdu = _language == AppLanguage.urduInDevanagari;
    if (_rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (RewardedAd ad) {
          ad.dispose();
          _rewardedAd = null;
          _loadRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
          ad.dispose();
          _rewardedAd = null;
          _loadRewardedAd();
        },
      );
      _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isUrdu
                      ? 'माशाअल्लाह! आपकी दुआ व हिफ़्ज़ के लिए नेक हौसला-अफ़ज़ाई मिली।'
                      : 'MashaAllah! Reward earned for your learning session.',
                ),
              ),
            );
          }
        },
      );
    } else {
      _loadRewardedAd();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isUrdu
                ? 'रिवॉर्डेड विज्ञापन लोड हो रहा है, थोड़ी देर बाद फिर आज़माएँ।'
                : 'Rewarded ad is loading, please try again shortly.',
          ),
        ),
      );
    }
  }

  void _toggleLanguage(AppLanguage lang) {
    setState(() {
      _language = lang;
    });
  }

  void _openTab(int index) {
    setState(() {
      _selectedIndex = index;
      _tabSwitchCount += 1;
    });
    if (_tabSwitchCount % 5 == 0 && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (InterstitialAd ad) {
          ad.dispose();
          _interstitialAd = null;
          _loadInterstitialAd();
        },
        onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
          ad.dispose();
          _interstitialAd = null;
          _loadInterstitialAd();
        },
      );
      _interstitialAd!.show();
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      HomeTabView(
        language: _language,
        onLanguageChanged: _toggleLanguage,
        onOpenTab: _openTab,
        onShowRewarded: _showRewardedAd,
      ),
      PrayersTabView(language: _language),
      QuranAndQaidaTabView(language: _language),
      DuaAndTasbeehTabView(language: _language),
    ];

    return Scaffold(
      body: SafeArea(
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (_isBannerLoaded && _bannerAd != null)
            Container(
              color: const Color(0xFF0A3328),
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              alignment: Alignment.center,
              child: AdWidget(ad: _bannerAd!),
            ),
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF0A3328),
              border: Border(
                top: BorderSide(color: Color(0xFF1F6B54), width: 1),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: _openTab,
              type: BottomNavigationBarType.fixed,
              backgroundColor: const Color(0xFF0A3328),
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
                  icon: Icon(Icons.mosque_rounded),
                  label: 'Prayers',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.menu_book_rounded),
                  label: 'Quran & Qaida',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.volunteer_activism_rounded),
                  label: 'Dua & Tasbeeh',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandLogoBadge extends StatelessWidget {
  final String label;

  const _BrandLogoBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: <Color>[Color(0xFF1E785D), Color(0xFF0F4737)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: NoorIslamApp.goldAccent.withOpacity(0.75)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(
            Icons.auto_awesome_rounded,
            color: NoorIslamApp.goldAccent,
            size: 17,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              color: NoorIslamApp.textPrimary,
            ),
          ),
        ],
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
                        ? const Color(0xFF052419)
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
                        ? const Color(0xFF052419)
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
  final VoidCallback onShowRewarded;

  const HomeTabView({
    super.key,
    required this.language,
    required this.onLanguageChanged,
    required this.onOpenTab,
    required this.onShowRewarded,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUrdu = language == AppLanguage.urduInDevanagari;
    final DuaInfo featuredDua = IslamicData.duas.first;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: <Color>[Color(0xFF22C55E), Color(0xFF059669)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.mosque_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Noor Islam',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: NoorIslamApp.textPrimary,
                      ),
                    ),
                    Text(
                      isUrdu
                          ? 'सुन्नत नमाज़ • क़ायदा • क़ुरआन • तस्बीह'
                          : 'Sunnah Salah • Qaida • Quran • Tasbeeh',
                      style: const TextStyle(
                        fontSize: 12,
                        color: NoorIslamApp.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            _BrandLogoBadge(label: isUrdu ? 'नूर पाक' : 'Noor'),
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
              colors: <Color>[Color(0xFF1A6B52), Color(0xFF0E4233)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF2C8A6D)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    isUrdu
                        ? 'पाँच वक़्त नमाज़ व सुन्नत तरीक़ा'
                        : '5 Daily Prayers & Sunnah Guide',
                    style: const TextStyle(
                      color: NoorIslamApp.emeraldAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  InkWell(
                    onTap: () => onOpenTab(1),
                    child: Text(
                      isUrdu ? 'खोलें →' : 'Open →',
                      style: const TextStyle(
                        color: NoorIslamApp.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isUrdu
                    ? 'फ़ज़्र • ज़ुहर • अस्र • मग़रिब • इशा (अरबी व तर्जुमे के साथ)'
                    : 'Fajr • Dhuhr • Asr • Maghrib • Isha (with Arabic & Meaning)',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: NoorIslamApp.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => onOpenTab(2),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NoorIslamApp.emeraldAccent,
                        foregroundColor: const Color(0xFF052419),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(
                        isUrdu ? 'क़ायदा / पढ़ना सीखें' : 'Learn Qaida',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: onShowRewarded,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: NoorIslamApp.goldAccent,
                      side: const BorderSide(color: NoorIslamApp.goldAccent),
                    ),
                    icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                    label: Text(
                      isUrdu ? 'सपोर्ट / रिवॉर्ड' : 'Support',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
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
                isUrdu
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
                isUrdu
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

class PrayersTabView extends StatelessWidget {
  final AppLanguage language;

  const PrayersTabView({super.key, required this.language});

  static const List<SalahStep> _salahSteps = <SalahStep>[
    SalahStep(
      titleUrdu: '1. नियत व तकबीर-ए-तहरीमा',
      titleEnglish: '1. Intention & Takbeer al-Ihram',
      actionUrdu:
          'क़िब्ले की तरफ़ रुख़ करके दिल में नमाज़ की नियत करें और दोनों हाथ कानों/कंधों तक उठाकर "अल्लाहु अकबर" कहें।',
      actionEnglish:
          'Face the Qiblah, form intention in the heart, raise hands, and say "Allahu Akbar".',
      arabic: 'اللَّهُ أَكْبَرُ',
      translationUrdu: 'तर्जुमा: अल्लाह सबसे बड़ा है।',
      translationEnglish: 'Meaning: Allah is the Greatest.',
    ),
    SalahStep(
      titleUrdu: '2. सना (शुरुआती दुआ)',
      titleEnglish: '2. Opening Supplication (Thana)',
      actionUrdu:
          'हाथ बाँधकर (सीने पर या नाफ़ के नीचे सुन्नत तरीके के मुताबिक़) सना पढ़ें।',
      actionEnglish:
          'Place hands and recite the opening supplication quietly.',
      arabic:
          'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ وَتَبَارَكَ اسْمُكَ وَتَعَالَى جَدُّكَ وَلَا إِلَهَ غَيْرُكَ',
      translationUrdu:
          'तर्जुमा: ऐ अल्लाह! तू पाक है अपनी तारीफ़ के साथ, तेरा नाम बरकत वाला है, तेरी शान बुलंद है और तेरे सिवा कोई माबूद नहीं।',
      translationEnglish:
          'Meaning: Glory and praise be to You, O Allah; blessed is Your Name, exalted is Your Majesty, and there is no deity worthy of worship besides You.',
    ),
    SalahStep(
      titleUrdu: '3. ताव्वुज़, तस्मिया व सूरह फ़ातिहा',
      titleEnglish: '3. Seeking Refuge, Basmala & Surah Al-Fatihah',
      actionUrdu:
          'अऊज़ुबिल्लाह और बिस्मिल्लाह पढ़कर सूरह अल-फ़ातिहा और फिर कोई सूरह या आयतें पढ़ें।',
      actionEnglish:
          'Seek refuge in Allah, recite Basmala, Surah Al-Fatihah, and another passage.',
      arabic:
          'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ • الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
      translationUrdu:
          'तर्जुमा: शुरू अल्लाह के नाम से जो बड़ा मेहरबान निहायत रहम वाला है। तमाम तारीफ़ें अल्लाह के लिए हैं जो तमाम जहानों का रब है।',
      translationEnglish:
          'Meaning: In the name of Allah, the Entirely Merciful, the Especially Merciful. All praise is due to Allah, Lord of all worlds.',
    ),
    SalahStep(
      titleUrdu: '4. रुकूअ व क़ौमा (खड़ा होना)',
      titleEnglish: '4. Ruku (Bowing) & Rising',
      actionUrdu:
          'तकबीर कहकर रुकूअ में झुकें, पीठ सीधी रखें और रुकूअ की तस्बीह पढ़ें; फिर उठते हुए "समिअल्लाहु लिमन हमिदह" कहें।',
      actionEnglish:
          'Bow with back straight, recite Ruku tasbeeh, then rise saying "Sami Allahu liman hamidah".',
      arabic:
          'سُبْحَانَ رَبِّيَ الْعَظِيمِ • سَمِعَ اللَّهُ لِمَنْ حَمِدَهُ',
      translationUrdu:
          'तर्जुमा: पाक है मेरा रब जो सबसे अज़ीम है। अल्लाह ने सुन लिया जिसने उसकी तारीफ़ की।',
      translationEnglish:
          'Meaning: Glory to my Lord, the Almighty. Allah hears whoever praises Him.',
    ),
    SalahStep(
      titleUrdu: '5. सजदा (दो सजदे)',
      titleEnglish: '5. Sujood (Prostration)',
      actionUrdu:
          'तकबीर कहकर सात अंगों (पेशानी-नाक, दोनों हथेलियाँ, दोनों घुटने, दोनों पैरों की उंगलियाँ) पर सजदा करें।',
      actionEnglish:
          'Prostrate on forehead/nose, palms, knees, and toes; recite Sujood tasbeeh.',
      arabic: 'سُبْحَانَ رَبِّيَ الْأَعْلَى',
      translationUrdu: 'तर्जुमा: पाक है मेरा रब जो सबसे बुलंद है।',
      translationEnglish: 'Meaning: Glory to my Lord, the Most High.',
    ),
    SalahStep(
      titleUrdu: '6. अत्तहियात, दरूद, दुआ व सलाम',
      titleEnglish: '6. Tashahhud, Salawat, Dua & Salam',
      actionUrdu:
          'बैठकर अत्तहियात, दरूद-ए-इब्राहीमी और मसनून दुआ पढ़ें, फिर दाएँ और बाएँ सलाम फेरकर नमाज़ पूरी करें।',
      actionEnglish:
          'Recite Tashahhud, Salawat, and supplication while sitting, then turn right and left to give Salam.',
      arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
      translationUrdu: 'तर्जुमा: आप पर सलामती हो और अल्लाह की रहमत।',
      translationEnglish: 'Meaning: Peace be upon you and the mercy of Allah.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isUrdu = language == AppLanguage.urduInDevanagari;

    const List<(String, String, String, String)> fivePrayers =
        <(String, String, String, String)>[
      (
        'फ़ज़्र',
        'Fajr',
        'सुब्ह सादिक़ से सूर्योदय (तुलूअ) तक',
        'Dawn until sunrise',
      ),
      (
        'ज़ुहर',
        'Dhuhr',
        'दोपहर ढलने के बाद से अस्र के वक़्त तक',
        'After zenith until Asr',
      ),
      (
        'अस्र',
        'Asr',
        'दोपहर बाद से सूरज डूबने से पहले तक',
        'Afternoon until before sunset',
      ),
      (
        'मग़रिब',
        'Maghrib',
        'सूरज डूबने के तुरंत बाद से शफ़क़ जाने तक',
        'Just after sunset until twilight fades',
      ),
      (
        'इशा',
        'Isha',
        'शफ़क़ के बाद से सुब्ह सादिक़ तक',
        'After twilight until dawn',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          isUrdu
              ? 'पाँच वक़्त नमाज़ व सुन्नत तरीक़ा'
              : 'Five Daily Prayers & Sunnah Method',
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ...fivePrayers.map((item) {
          final (String uName, String eName, String uTime, String eTime) = item;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: NoorIslamApp.cardDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: NoorIslamApp.borderDark),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  isUrdu ? uName : eName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: NoorIslamApp.emeraldAccent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isUrdu ? uTime : eTime,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: NoorIslamApp.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 14),
        Text(
          isUrdu
              ? 'नमाज़ पढ़ने का सुन्नत तरीक़ा (तर्जुमे के साथ)'
              : 'Step-by-Step Sunnah Salah (With Translation)',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.goldAccent,
          ),
        ),
        const SizedBox(height: 10),
        ..._salahSteps.map((step) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: NoorIslamApp.cardDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: NoorIslamApp.borderDark),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  isUrdu ? step.titleUrdu : step.titleEnglish,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: NoorIslamApp.emeraldAccent,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isUrdu ? step.actionUrdu : step.actionEnglish,
                  style: const TextStyle(
                    fontSize: 13,
                    color: NoorIslamApp.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  step.arabic,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isUrdu ? step.translationUrdu : step.translationEnglish,
                  style: const TextStyle(
                    fontSize: 13,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class QuranAndQaidaTabView extends StatefulWidget {
  final AppLanguage language;

  const QuranAndQaidaTabView({super.key, required this.language});

  @override
  State<QuranAndQaidaTabView> createState() => _QuranAndQaidaTabViewState();
}

class _QuranAndQaidaTabViewState extends State<QuranAndQaidaTabView> {
  final FlutterTts _flutterTts = FlutterTts();
  int _lessonIndex = 0;
  bool _isAutoPlaying = false;
  bool _isRepeatEnabled = true;
  bool _isSpeaking = false;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _flutterTts.setSpeechRate(0.42);
      await _flutterTts.setPitch(1.0);
      _flutterTts.setCompletionHandler(() {
        if (mounted) {
          setState(() {
            _isSpeaking = false;
          });
        }
      });
      _flutterTts.setCancelHandler(() {
        if (mounted) {
          setState(() {
            _isSpeaking = false;
          });
        }
      });
    } catch (_) {}
  }

  Future<void> _speakText(String text, {bool preferArabic = false}) async {
    final String clean = text.trim();
    if (clean.isEmpty) return;
    try {
      await _flutterTts.stop();
      if (preferArabic) {
        try {
          await _flutterTts.setLanguage('ar-SA');
        } catch (_) {}
      } else {
        try {
          await _flutterTts.setLanguage(
            widget.language == AppLanguage.urduInDevanagari
                ? 'hi-IN'
                : 'en-US',
          );
        } catch (_) {}
      }
      if (mounted) {
        setState(() {
          _isSpeaking = true;
        });
      }
      await _flutterTts.speak(clean);
    } catch (_) {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    }
  }

  Future<void> _stopSpeaking() async {
    try {
      await _flutterTts.stop();
    } catch (_) {}
    if (mounted) {
      setState(() {
        _isSpeaking = false;
      });
    }
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _flutterTts.stop();
    super.dispose();
  }

  void _speakCurrentLesson() {
    final QaidaLesson current = IslamicData.qaidaLessons[_lessonIndex];
    final bool isUrdu = widget.language == AppLanguage.urduInDevanagari;
    final String spoken = isUrdu
        ? '${current.nameUrduInDevanagari}। ${current.guideUrduInDevanagari}'
        : '${current.nameEnglish}. ${current.guideEnglish}';
    _speakText(spoken, preferArabic: false);
  }

  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    setState(() {
      _isAutoPlaying = true;
    });
    _speakCurrentLesson();
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      final int total = IslamicData.qaidaLessons.length;
      if (_lessonIndex + 1 < total) {
        setState(() {
          _lessonIndex += 1;
        });
        _speakCurrentLesson();
      } else if (_isRepeatEnabled) {
        setState(() {
          _lessonIndex = 0;
        });
        _speakCurrentLesson();
      } else {
        _stopAutoPlay();
      }
    });
  }

  void _stopAutoPlay() {
    _autoPlayTimer?.cancel();
    _stopSpeaking();
    setState(() {
      _isAutoPlaying = false;
    });
  }

  void _nextLesson() {
    final int total = IslamicData.qaidaLessons.length;
    setState(() {
      if (_lessonIndex + 1 < total) {
        _lessonIndex += 1;
      } else if (_isRepeatEnabled) {
        _lessonIndex = 0;
      }
    });
    if (_isAutoPlaying || _isSpeaking) {
      _speakCurrentLesson();
    }
  }

  void _prevLesson() {
    final int total = IslamicData.qaidaLessons.length;
    setState(() {
      if (_lessonIndex > 0) {
        _lessonIndex -= 1;
      } else if (_isRepeatEnabled) {
        _lessonIndex = total - 1;
      }
    });
    if (_isAutoPlaying || _isSpeaking) {
      _speakCurrentLesson();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isUrdu = widget.language == AppLanguage.urduInDevanagari;
    final QaidaLesson current = IslamicData.qaidaLessons[_lessonIndex];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          isUrdu
              ? 'क़ायदा व आवाज़ गाइड (ऑटो-प्ले व रिपीट)'
              : 'Qaida & Voice Guide (Auto-Play & Repeat)',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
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
                isUrdu
                    ? current.chapterUrduInDevanagari
                    : current.chapterEnglish,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.goldAccent,
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  current.arabicSymbol,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: NoorIslamApp.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isUrdu ? current.nameUrduInDevanagari : current.nameEnglish,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: NoorIslamApp.emeraldAccent,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                isUrdu ? current.guideUrduInDevanagari : current.guideEnglish,
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isSpeaking ? _stopSpeaking : _speakCurrentLesson,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: NoorIslamApp.goldAccent,
                        side: const BorderSide(color: NoorIslamApp.goldAccent),
                      ),
                      icon: Icon(
                        _isSpeaking
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                      ),
                      label: Text(
                        _isSpeaking
                            ? (isUrdu ? 'आवाज़ रोकें' : 'Stop Voice')
                            : (isUrdu ? 'आवाज़ सुनें' : 'Listen'),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  IconButton.filledTonal(
                    onPressed: _prevLesson,
                    icon: const Icon(Icons.skip_previous_rounded),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isAutoPlaying ? _stopAutoPlay : _startAutoPlay,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isAutoPlaying
                            ? Colors.redAccent
                            : NoorIslamApp.emeraldAccent,
                        foregroundColor: _isAutoPlaying
                            ? Colors.white
                            : const Color(0xFF052419),
                      ),
                      icon: Icon(
                        _isAutoPlaying
                            ? Icons.stop_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(
                        _isAutoPlaying
                            ? (isUrdu ? 'रोकें (Stop)' : 'Stop')
                            : (isUrdu ? 'ऑटो पढ़ना शुरू' : 'Auto Play'),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: _nextLesson,
                    icon: const Icon(Icons.skip_next_rounded),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _isRepeatEnabled = !_isRepeatEnabled;
                      });
                    },
                    icon: Icon(
                      Icons.repeat_rounded,
                      color: _isRepeatEnabled
                          ? NoorIslamApp.goldAccent
                          : NoorIslamApp.textSecondary,
                    ),
                    tooltip: isUrdu ? 'बार-बार दोहराएं' : 'Repeat',
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          isUrdu
              ? 'क़ुरआन सूरह व तर्जुमा (आवाज़ के साथ)'
              : 'Quran Surahs & Translation (With Voice)',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        ...IslamicData.surahs.map((SurahInfo surah) {
          final String speakLine = isUrdu
              ? '${surah.nameUrduInDevanagari}। ${surah.meaningUrduInDevanagari}'
              : '${surah.nameEnglish}. ${surah.meaningEnglish}';
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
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
                      radius: 15,
                      backgroundColor: NoorIslamApp.cardElevated,
                      child: Text(
                        surah.number,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: NoorIslamApp.emeraldAccent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isUrdu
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
                const SizedBox(height: 8),
                Text(
                  isUrdu
                      ? surah.meaningUrduInDevanagari
                      : surah.meaningEnglish,
                  style: const TextStyle(
                    fontSize: 13,
                    color: NoorIslamApp.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => _speakText(speakLine, preferArabic: false),
                    icon: const Icon(
                      Icons.volume_up_rounded,
                      color: NoorIslamApp.emeraldAccent,
                      size: 18,
                    ),
                    label: Text(
                      isUrdu ? 'सुनें' : 'Listen',
                      style: const TextStyle(
                        color: NoorIslamApp.emeraldAccent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class DuaAndTasbeehTabView extends StatefulWidget {
  final AppLanguage language;

  const DuaAndTasbeehTabView({super.key, required this.language});

  @override
  State<DuaAndTasbeehTabView> createState() => _DuaAndTasbeehTabViewState();
}

class _DuaAndTasbeehTabViewState extends State<DuaAndTasbeehTabView> {
  int _tasbeehIndex = 0;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final bool isUrdu = widget.language == AppLanguage.urduInDevanagari;
    final TasbeehItem currentTasbeeh = IslamicData.tasbeehItems[_tasbeehIndex];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          isUrdu ? 'तस्बीह काउंटर' : 'Tasbeeh Counter',
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NoorIslamApp.cardDark,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: NoorIslamApp.borderDark),
          ),
          child: Column(
            children: <Widget>[
              Wrap(
                spacing: 8,
                children: List<Widget>.generate(IslamicData.tasbeehItems.length,
                    (int i) {
                  final TasbeehItem item = IslamicData.tasbeehItems[i];
                  final bool selected = i == _tasbeehIndex;
                  return ChoiceChip(
                    selected: selected,
                    label: Text(
                      isUrdu ? item.titleUrduInDevanagari : item.titleEnglish,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _tasbeehIndex = i;
                        _count = 0;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 14),
              Text(
                currentTasbeeh.arabic,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: NoorIslamApp.goldAccent,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isUrdu
                    ? currentTasbeeh.meaningUrduInDevanagari
                    : currentTasbeeh.meaningEnglish,
                style: const TextStyle(
                  fontSize: 13,
                  color: NoorIslamApp.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '$_count / ${currentTasbeeh.defaultTarget}',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: NoorIslamApp.emeraldAccent,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _count += 1;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NoorIslamApp.emeraldAccent,
                      foregroundColor: const Color(0xFF052419),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(
                      isUrdu ? 'गिनें (+1)' : 'Count (+1)',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _count = 0;
                      });
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(isUrdu ? 'रीसेट' : 'Reset'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          isUrdu ? 'रोज़मर्रा की दुआएं' : 'Daily Duas',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: NoorIslamApp.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        ...IslamicData.duas.map((DuaInfo dua) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: NoorIslamApp.cardDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: NoorIslamApp.borderDark),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  isUrdu ? dua.titleUrduInDevanagari : dua.titleEnglish,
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
                  isUrdu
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
        }),
      ],
    );
  }
}
