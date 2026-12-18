import 'package:flutter/material.dart';
import '../../services/ad_service.dart';

class RewardedAdButton extends StatefulWidget {
  final AdService adService;
  final String label;
  final VoidCallback? onRewardEarned;

  const RewardedAdButton({
    super.key,
    required this.adService,
    this.label = 'Rewarded Ad देखें',
    this.onRewardEarned,
  });

  @override
  State<RewardedAdButton> createState() => _RewardedAdButtonState();
}

class _RewardedAdButtonState extends State<RewardedAdButton> {
  bool _loading = false;

  Future<void> _onPressed() async {
    if (_loading) return;
    setState(() => _loading = true);

    await widget.adService.initialize();
    if (!widget.adService.isRewardedLoaded) {
      await widget.adService.loadRewarded();
    }

    final bool earned = await widget.adService.showRewardedAd();

    if (!mounted) return;
    setState(() => _loading = false);

    if (earned) {
      widget.onRewardEarned?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reward अनलॉक हो गया!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ad अभी तैयार नहीं है या पूरा नहीं देखा गया।'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: _loading ? null : _onPressed,
      icon: _loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.card_giftcard),
      label: Text(_loading ? 'लोड हो रहा है...' : widget.label),
    );
  }
}
