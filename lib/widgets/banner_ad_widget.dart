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
    await widget.adService.initialize();
    final BannerAd ad = widget.adService.createBannerAd(
      onLoaded: (Ad loadedAd) {
        if (!mounted) return;
        setState(() {
          _bannerAd = loadedAd as BannerAd;
          _isLoaded = true;
        });
      },
      onFailed: (Ad failedAd, LoadAdError error) {
        if (!mounted) return;
        setState(() {
          _bannerAd = null;
          _isLoaded = false;
        });
      },
    );
    await ad.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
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
