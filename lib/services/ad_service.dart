import 'package:flutter/foundation.dart';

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
    _isInitialized = true;
    _isBannerLoaded = true;
    _isInterstitialLoaded = true;
    _isRewardedLoaded = true;
    notifyListeners();
  }

  Future<void> loadInterstitial() async {
    _isInterstitialLoaded = true;
    notifyListeners();
  }

  Future<void> showInterstitialIfReady() async {
    if (!_isInterstitialLoaded) return;
    _isInterstitialLoaded = false;
    notifyListeners();
    await loadInterstitial();
  }

  Future<void> loadRewarded() async {
    _isRewardedLoaded = true;
    notifyListeners();
  }

  Future<bool> showRewardedAd() async {
    if (!_isRewardedLoaded) return false;
    _isRewardedLoaded = false;
    notifyListeners();
    await loadRewarded();
    return true;
  }
}
