
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

// --------------------------------------------------
// ADMOB CONFIGURATION
// --------------------------------------------------

class AdIdsConfig {
  static const String appId =
      'ca-app-pub-6984446578790528~3846307168';

  static const String bannerAdUnitId =
      'ca-app-pub-6984446578790528/7506350574';

  static const String interstitialAdUnitId =
      'ca-app-pub-6984446578790528/3962003026';

  static const String rewardedAdUnitId =
      'ca-app-pub-6984446578790528/6013451293';

  // Google official test ad IDs

  static const String testBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';

  static const String testInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';

  static const String testRewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';
}

// --------------------------------------------------
// AD SERVICE
// --------------------------------------------------

class AdService extends ChangeNotifier {
  bool _isInitialized = false;
  bool _isBannerLoaded = false;
  bool _isInterstitialLoaded = false;
  bool _isRewardedLoaded = false;

  bool _isInterstitialLoading = false;
  bool _isRewardedLoading = false;
  bool _isDisposed = false;

  Future<void>? _initializationFuture;

  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  // --------------------------------------------------
  // GETTERS
  // --------------------------------------------------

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

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  // --------------------------------------------------
  // INITIALIZE ADMOB
  // --------------------------------------------------

  Future<void> initialize() {
    if (_isDisposed || _isInitialized) {
      return Future<void>.value();
    }

    return _initializationFuture ??= _initializeAds();
  }

  Future<void> _initializeAds() async {
    try {
      debugPrint('Noor Muslim: Initializing Google Mobile Ads...');

      await MobileAds.instance.initialize();

      if (_isDisposed) return;

      _isInitialized = true;

      debugPrint('Noor Muslim: Google Mobile Ads initialized.');

      _notifySafely();

      // Load ads in background.
      // App startup will not wait for ad loading.

      unawaited(loadInterstitial());
      unawaited(loadRewarded());
    } catch (error, stackTrace) {
      debugPrint('Noor Muslim AdMob Initialization Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      _initializationFuture = null;

      rethrow;
    }
  }

  // --------------------------------------------------
  // CREATE BANNER AD
  // --------------------------------------------------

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
          if (_isDisposed) return;

          _isBannerLoaded = true;

          debugPrint('Noor Muslim: Banner Ad loaded.');

          _notifySafely();

          onLoaded(ad);
        },

        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          if (_isDisposed) return;

          _isBannerLoaded = false;

          debugPrint('Noor Muslim Banner Ad Error: $error');

          _notifySafely();

          onFailed(ad, error);
        },
      ),
    );
  }

  // --------------------------------------------------
  // LOAD INTERSTITIAL AD
  // --------------------------------------------------

  Future<void> loadInterstitial() async {
    if (_isDisposed ||
        !_isInitialized ||
        _interstitialAd != null ||
        _isInterstitialLoading) {
      return;
    }

    _isInterstitialLoading = true;

    try {
      debugPrint('Noor Muslim: Loading Interstitial Ad...');

      await InterstitialAd.load(
        adUnitId: interstitialAdUnitId,
        request: const AdRequest(),

        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            _isInterstitialLoading = false;

            if (_isDisposed) {
              ad.dispose();
              return;
            }

            _interstitialAd = ad;
            _isInterstitialLoaded = true;

            debugPrint('Noor Muslim: Interstitial Ad loaded.');

            _notifySafely();
          },

          onAdFailedToLoad: (LoadAdError error) {
            _isInterstitialLoading = false;
            _interstitialAd = null;
            _isInterstitialLoaded = false;

            debugPrint('Interstitial Ad Error: $error');

            _notifySafely();
          },
        ),
      );
    } catch (error, stackTrace) {
      _isInterstitialLoading = false;

      debugPrint('Interstitial Load Exception: $error');
      debugPrintStack(stackTrace: stackTrace);

      _notifySafely();
    }
  }

  // --------------------------------------------------
  // SHOW INTERSTITIAL AD
  // --------------------------------------------------

  Future<void> showInterstitialIfReady() async {
    if (_isDisposed || !_isInitialized) return;

    final InterstitialAd? ad = _interstitialAd;

    if (ad == null) {
      await loadInterstitial();
      return;
    }

    _interstitialAd = null;
    _isInterstitialLoaded = false;

    ad.fullScreenContentCallback =
        FullScreenContentCallback<InterstitialAd>(
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        debugPrint('Interstitial Ad dismissed.');

        ad.dispose();

        _notifySafely();

        unawaited(loadInterstitial());
      },

      onAdFailedToShowFullScreenContent:
          (InterstitialAd ad, AdError error) {
        debugPrint('Interstitial Show Error: $error');

        ad.dispose();

        _notifySafely();

        unawaited(loadInterstitial());
      },
    );

    _notifySafely();

    try {
      await ad.show();
    } catch (error, stackTrace) {
      debugPrint('Interstitial Show Exception: $error');
      debugPrintStack(stackTrace: stackTrace);

      ad.dispose();

      unawaited(loadInterstitial());
    }
  }

  // --------------------------------------------------
  // LOAD REWARDED AD
  // --------------------------------------------------

  Future<void> loadRewarded() async {
    if (_isDisposed ||
        !_isInitialized ||
        _rewardedAd != null ||
        _isRewardedLoading) {
      return;
    }

    _isRewardedLoading = true;

    try {
      debugPrint('Noor Muslim: Loading Rewarded Ad...');

      await RewardedAd.load(
        adUnitId: rewardedAdUnitId,
        request: const AdRequest(),

        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            _isRewardedLoading = false;

            if (_isDisposed) {
              ad.dispose();
              return;
            }

            _rewardedAd = ad;
            _isRewardedLoaded = true;

            debugPrint('Noor Muslim: Rewarded Ad loaded.');

            _notifySafely();
          },

          onAdFailedToLoad: (LoadAdError error) {
            _isRewardedLoading = false;
            _rewardedAd = null;
            _isRewardedLoaded = false;

            debugPrint('Rewarded Ad Error: $error');

            _notifySafely();
          },
        ),
      );
    } catch (error, stackTrace) {
      _isRewardedLoading = false;

      debugPrint('Rewarded Load Exception: $error');
      debugPrintStack(stackTrace: stackTrace);

      _notifySafely();
    }
  }

  // --------------------------------------------------
  // SHOW REWARDED AD
  // --------------------------------------------------

  Future<bool> showRewardedAd() async {
    if (_isDisposed || !_isInitialized) {
      return false;
    }

    final RewardedAd? ad = _rewardedAd;

    if (ad == null) {
      await loadRewarded();
      return false;
    }

    // Prevent the same ad from being shown twice.

    _rewardedAd = null;
    _isRewardedLoaded = false;

    final Completer<bool> rewardCompleter = Completer<bool>();

    bool rewardEarned = false;

    void finish(bool result) {
      if (!rewardCompleter.isCompleted) {
        rewardCompleter.complete(result);
      }
    }

    ad.fullScreenContentCallback =
        FullScreenContentCallback<RewardedAd>(
      onAdDismissedFullScreenContent: (RewardedAd ad) {
        debugPrint('Rewarded Ad dismissed.');

        ad.dispose();

        finish(rewardEarned);

        _notifySafely();

        unawaited(loadRewarded());
      },

      onAdFailedToShowFullScreenContent:
          (RewardedAd ad, AdError error) {
        debugPrint('Rewarded Show Error: $error');

        ad.dispose();

        finish(false);

        _notifySafely();

        unawaited(loadRewarded());
      },
    );

    _notifySafely();

    try {
      await ad.show(
        onUserEarnedReward: (
          AdWithoutView adWithoutView,
          RewardItem reward,
        ) {
          rewardEarned = true;

          debugPrint(
            'Reward earned: ${reward.amount} ${reward.type}',
          );
        },
      );
    } catch (error, stackTrace) {
      debugPrint('Rewarded Show Exception: $error');
      debugPrintStack(stackTrace: stackTrace);

      ad.dispose();

      finish(false);

      unawaited(loadRewarded());
    }

    return rewardCompleter.future;
  }

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  @override
  void dispose() {
    _isDisposed = true;

    _interstitialAd?.dispose();
    _rewardedAd?.dispose();

    _interstitialAd = null;
    _rewardedAd = null;

    _isBannerLoaded = false;
    _isInterstitialLoaded = false;
    _isRewardedLoaded = false;

    super.dispose();
  }
}
