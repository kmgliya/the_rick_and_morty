import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class PortalVortex extends StatefulWidget {
  final bool isOpening;
  final VoidCallback onTap;

  const PortalVortex({
    super.key,
    required this.isOpening,
    required this.onTap,
  });

  @override
  State<PortalVortex> createState() => _PortalVortexState();
}

class _PortalVortexState extends State<PortalVortex>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant PortalVortex oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpening != oldWidget.isOpening) {
      _controller.duration = Duration(milliseconds: widget.isOpening ? 700 : 6000);
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isOpening ? null : widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: widget.isOpening ? 200 : 180,
        height: widget.isOpening ? 200 : 180,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.portalGreen.withValues(alpha: widget.isOpening ? 0.6 : 0.25),
              blurRadius: widget.isOpening ? 40 : 20,
              spreadRadius: widget.isOpening ? 8 : 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            RotationTransition(
              turns: _controller,
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      AppTheme.portalGreen,
                      Color(0xFF0A3D0A),
                      AppTheme.portalGlow,
                      Color(0xFF062606),
                      AppTheme.portalGreen,
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: 135,
              height: 135,
              decoration: BoxDecoration(
                color: AppTheme.background,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.portalGreen, width: 2),
              ),
              alignment: Alignment.center,
              child: Text(
                widget.isOpening ? 'ПРЫЖОК...' : 'ОТКРЫТЬ\nПОРТАЛ',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.portalGreen,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
