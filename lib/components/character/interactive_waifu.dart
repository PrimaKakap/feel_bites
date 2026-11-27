//lib/components/character/interactive_waifu.dart
import 'package:flutter/material.dart';

enum WaifuExpression {
  netral('assets/images/waifu_netral.png'),
  shock('assets/images/waifu_shock.png'),
  blush('assets/images/waifu_blush.png'),
  kematian('assets/images/waifu_kematian_500x732.png');

  final String assetPath;
  const WaifuExpression(this.assetPath);
}

class InteractiveWaifu extends StatefulWidget {
  final WaifuExpression expression;
  final double width;
  final double height;
  final VoidCallback? onTap;
  final VoidCallback? onPet;
  final VoidCallback? onPetEnd;

  const InteractiveWaifu({
    super.key,
    required this.expression,
    required this.width,
    required this.height,
    this.onTap,
    this.onPet,
    this.onPetEnd,
  });

  @override
  State<InteractiveWaifu> createState() => _InteractiveWaifuState();
}

class _InteractiveWaifuState extends State<InteractiveWaifu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _wiggleController;
  late final Animation<double> _wiggleAngle;

  double _dragDistance = 0.0;
  bool _isPetting = false;
  bool _shockBounce = false;

  static const double _petThreshold = 16.0;

  bool get _shouldStopWiggle =>
      widget.expression == WaifuExpression.shock ||
      widget.expression == WaifuExpression.kematian;

  @override
  void initState() {
    super.initState();
    _wiggleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );

    _wiggleAngle = Tween<double>(
      begin: -0.045,
      end: 0.045,
    ).animate(
      CurvedAnimation(
        parent: _wiggleController,
        curve: Curves.easeInOutSine,
      ),
    );

    if (!_shouldStopWiggle) {
      _wiggleController.repeat(reverse: true);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final exp in WaifuExpression.values) {
      precacheImage(AssetImage(exp.assetPath), context);
    }
    precacheImage(const AssetImage('assets/images/meja_rusak.png'), context);
  }

  @override
  void didUpdateWidget(covariant InteractiveWaifu oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (_shouldStopWiggle) {
      _wiggleController.stop();
      if (widget.expression == WaifuExpression.shock &&
          oldWidget.expression != WaifuExpression.shock) {
        setState(() => _shockBounce = true);
        Future.delayed(const Duration(milliseconds: 140), () {
          if (mounted) setState(() => _shockBounce = false);
        });
      }
    } else {
      if (!_wiggleController.isAnimating) {
        _wiggleController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _wiggleController.dispose();
    super.dispose();
  }

  void _handlePanStart(DragStartDetails details) {
    _dragDistance = 0.0;
    _isPetting = false;
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    _dragDistance += details.delta.distance;
    if (_dragDistance >= _petThreshold && !_isPetting) {
      _isPetting = true;
      widget.onPet?.call();
    }
  }

  void _handlePanEnd() {
    if (_isPetting) {
      widget.onPetEnd?.call();
    }
    _dragDistance = 0.0;
    _isPetting = false;
  }

  @override
  Widget build(BuildContext context) {
    final isLocked = widget.expression == WaifuExpression.kematian;

    return IgnorePointer(
      ignoring: isLocked,
      child: GestureDetector(
        onTap: widget.onTap,
        onPanStart: _handlePanStart,
        onPanUpdate: _handlePanUpdate,
        onPanEnd: (_) => _handlePanEnd(),
        onPanCancel: _handlePanEnd,
        child: AnimatedBuilder(
          animation: _wiggleAngle,
          builder: (context, child) {
            return Transform.rotate(
              angle: _shouldStopWiggle ? 0.0 : _wiggleAngle.value,
              alignment: Alignment.bottomCenter,
              child: child,
            );
          },
          child: AnimatedScale(
            scale: _shockBounce ? 1.06 : 1.0,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOutBack,
            child: Image.asset(
              widget.expression.assetPath,
              width: widget.width,
              height: widget.height,
              fit: BoxFit.contain,
              gaplessPlayback: true,
            ),
          ),
        ),
      ),
    );
  }
}