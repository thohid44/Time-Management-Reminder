import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  const AnimatedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isOutlined = false,
    this.isLoading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isOutlined;
  final bool isLoading;
  final bool expand;

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final child = AnimatedScale(
      scale: _isPressed ? 0.96 : 1,
      duration: const Duration(milliseconds: 100),
      child: widget.isOutlined
          ? OutlinedButton.icon(
              onPressed: widget.isLoading ? null : widget.onPressed,
              icon: _buildIcon(),
              label: Text(widget.label),
            )
          : ElevatedButton.icon(
              onPressed: widget.isLoading ? null : widget.onPressed,
              icon: _buildIcon(),
              label: Text(widget.label),
            ),
    );

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: widget.expand
          ? SizedBox(width: double.infinity, child: child)
          : child,
    );
  }

  Widget _buildIcon() {
    if (widget.isLoading) {
      return const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      );
    }
    if (widget.icon != null) {
      return Icon(widget.icon, size: 20);
    }
    return const SizedBox.shrink();
  }
}
