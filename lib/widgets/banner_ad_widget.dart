import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart';

class BannerAdWidget extends StatefulWidget {
  final AdService adService;

  const BannerAdWidget({
    super.key,
    required this.adService,
  });

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  Future<void> _loadBanner() async {
    try {
      await widget.adService.initialize();
      if (!mounted) return;

      final BannerAd ad = widget.adService.createBannerAd(
        onLoaded: (Ad loadedAd) {
          if (!mounted) {
            loadedAd.dispose();
            return;
          }
          final BannerAd? previousAd = _bannerAd;
          setState(() {
            _bannerAd = loadedAd as BannerAd;
            _isLoaded = true;
          });
          if (previousAd != null && previousAd != loadedAd) {
            previousAd.dispose();
          }
        },
        onFailed: (Ad failedAd, LoadAdError error) {
          failedAd.dispose();
          if (!mounted) return;
          setState(() {
            _bannerAd = null;
            _isLoaded = false;
          });
        },
      );

      if (!mounted) {
        ad.dispose();
        return;
      }

      await ad.load();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _bannerAd = null;
        _isLoaded = false;
      });
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _bannerAd = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: _bannerAd!.size.width.toDouble(),
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
