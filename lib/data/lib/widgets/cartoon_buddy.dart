import 'package:flutter/material.dart';

enum CartoonMood {
  idle,
  speaking,
  celebrating,
  encouraging,
}

class CartoonBuddy extends StatefulWidget {
  final CartoonMood mood;
  final String message;
  final String? customImageAsset;

  const CartoonBuddy({
    super.key,
    required this.mood,
    required this.message,
    this.customImageAsset,
  });

  @override
  State<CartoonBuddy> createState() => _CartoonBuddyState();
}

class _CartoonBuddyState extends State<CartoonBuddy>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..repeat(reverse: true);

    _bounceAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _badgeColor() {
    switch (widget.mood) {
      case CartoonMood.celebrating:
        return const Color(0xFF06D6A0);
      case CartoonMood.speaking:
        return const Color(0xFF3A86FF);
      case CartoonMood.encouraging:
        return const Color(0xFFFF9F1C);
      case CartoonMood.idle:
        return const Color(0xFFFF6B6B);
    }
  }

  String _statusLabel() {
    switch (widget.mood) {
      case CartoonMood.celebrating:
        return 'शाबाशी! 🎉';
      case CartoonMood.speaking:
        return 'बोल रहा है...';
      case CartoonMood.encouraging:
        return 'फिर कोशिश करें!';
      case CartoonMood.idle:
        return 'बेबी किट दोस्त';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isActive =
        widget.mood == CartoonMood.speaking || widget.mood == CartoonMood.celebrating;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _badgeColor().withValues(alpha: 0.45), width: 2),
        boxShadow: [
          BoxShadow(
            color: _badgeColor().withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _bounceAnim,
            builder: (context, child) {
              final double dy = isActive ? -6.0 * _bounceAnim.value : -2.0 * _bounceAnim.value;
              final double scale = widget.mood == CartoonMood.celebrating
                  ? 1.0 + (0.06 * _bounceAnim.value)
                  : 1.0;

              return Transform.translate(
                offset: Offset(0, dy),
                child: Transform.scale(
                  scale: scale,
                  child: child,
                ),
              );
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        _badgeColor().withValues(alpha: 0.22),
                        _badgeColor().withValues(alpha: 0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(color: _badgeColor(), width: 2.5),
                  ),
                  child: widget.customImageAsset != null
                      ? ClipOval(
                          child: Image.asset(
                            widget.customImageAsset!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _buildCleanKidFace(),
                          ),
                        )
                      : _buildCleanKidFace(),
                ),
                if (widget.mood == CartoonMood.celebrating)
                  const Positioned(
                    top: -10,
                    right: -6,
                    child: Text('⭐', style: TextStyle(fontSize: 22)),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: _badgeColor().withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _statusLabel(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _badgeColor(),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.message,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCleanKidFace() {
    final bool isHappyWide =
        widget.mood == CartoonMood.celebrating || widget.mood == CartoonMood.speaking;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // प्यारी टोपी / बाल
        Container(
          width: 34,
          height: 10,
          decoration: BoxDecoration(
            color: _badgeColor(),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 2),
        // आँखें
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _eyeDot(),
            const SizedBox(width: 14),
            _eyeDot(),
          ],
        ),
        const SizedBox(height: 4),
        // मुस्कुराहट / बोलता मुँह
        Container(
          width: isHappyWide ? 24 : 18,
          height: isHappyWide ? 13 : 9,
          decoration: BoxDecoration(
            color: const Color(0xFFFF5A5F),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(isHappyWide ? 14 : 10),
              bottomRight: Radius.circular(isHappyWide ? 14 : 10),
              topLeft: const Radius.circular(3),
              topRight: const Radius.circular(3),
            ),
          ),
        ),
      ],
    );
  }

  Widget _eyeDot() {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        shape: BoxShape.circle,
      ),
    );
  }
}
