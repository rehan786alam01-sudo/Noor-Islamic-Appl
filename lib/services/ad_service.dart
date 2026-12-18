import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdIdsConfig {
  static const String appId = 'ca-app-pub-6984446578790528~3846307168';
  static const String bannerAdUnitId =
      'ca-app-pub-6984446578790528/7506350574';
  static const String interstitialAdUnitId =
      'ca-app-pub-6984446578790528/3962003026';
  static const String rewardedAdUnitId =
      'ca-app-pub-6984446578790528/6013451293';

  static const String testBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String testInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';
  static const String testRewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';
}

class AdService extends ChangeNotifier {
  bool _isInitialized = false;
  bool _isBannerLoaded = false;
  bool _isInterstitialLoaded = false;
  bool _isRewardedLoaded = false;

  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  bool get isInitialized => _isInitialized;
  bool get isBannerLoaded => _isBannerLoaded;
  bool get isInterstitialLoaded => _isInterstitialLoaded;
  bool get isRewardedLoaded => _isRewardedLoaded;

  String get appId => AdIdsConfig.appId;

  String get bannerAdUnitId => kReleaseMode
      ? AdIdsConfig.bannerAdUnitId
      : AdIdsConfig.testBannerAdUnitId;

  String get interstitialAdUnitId => kReleaseMode
      ? AdIdsConfig.interstitialAdUnitId
      : AdIdsConfig.testInterstitialAdUnitId;

  String get rewardedAdUnitId => kReleaseMode
      ? AdIdsConfig.rewardedAdUnitId
      : AdIdsConfig.testRewardedAdUnitId;

  Future<void> initialize() async {
    if (_isInitialized) return;
    await MobileAds.instance.initialize();
    _isInitialized = true;
    notifyListeners();

    await loadInterstitial();
    await loadRewarded();
  }

  BannerAd createBannerAd({
    required void Function(Ad ad) onLoaded,
    required void Function(Ad ad, LoadAdError error) onFailed,
  }) {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          _isBannerLoaded = true;
          notifyListeners();
          onLoaded(ad);
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          _isBannerLoaded = false;
          ad.dispose();
          notifyListeners();
          onFailed(ad, error);
        },
      ),
    );
  }

  Future<void> loadInterstitial() async {
    if (_interstitialAd != null) return;

    await InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialLoaded = true;
          notifyListeners();
        },
        onAdFailedToLoad: (LoadAdError error) {
          _interstitialAd = null;
          _isInterstitialLoaded = false;
          notifyListeners();
        },
      ),
    );
  }

  Future<void> showInterstitialIfReady() async {
    final InterstitialAd? ad = _interstitialAd;
    if (ad == null) {
      await loadInterstitial();
      return;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        ad.dispose();
        _interstitialAd = null;
        _isInterstitialLoaded = false;
        notifyListeners();
        loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        ad.dispose();
        _interstitialAd = null;
        _isInterstitialLoaded = false;
        notifyListeners();
        loadInterstitial();
      },
    );

    await ad.show();
  }

  Future<void> loadRewarded() async {
    if (_rewardedAd != null) return;

    await RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          _rewardedAd = ad;
          _isRewardedLoaded = true;
          notifyListeners();
        },
        onAdFailedToLoad: (LoadAdError error) {
          _rewardedAd = null;
          _isRewardedLoaded = false;
          notifyListeners();
        },
      ),
    );
  }

  Future<bool> showRewardedAd() async {
    final RewardedAd? ad = _rewardedAd;
    if (ad == null) {
      await loadRewarded();
      return false;
    }

    bool rewardEarned = false;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (RewardedAd ad) {
        ad.dispose();
        _rewardedAd = null;
        _isRewardedLoaded = false;
        notifyListeners();
        loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
        ad.dispose();
        _rewardedAd = null;
        _isRewardedLoaded = false;
        notifyListeners();
        loadRewarded();
      },
    );

    await ad.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        rewardEarned = true;
      },
    );

    return rewardEarned;
  }

  @override
  void dispose() {
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    super.dispose();
  }
}
