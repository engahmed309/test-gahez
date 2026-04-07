import 'package:flutter/material.dart';

class FavoriteButton extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final Color bgColor;
  final double elevation;

  const FavoriteButton({
    super.key,
    this.initialValue = false,
    this.onChanged,
    this.size = 20,
    this.activeColor = Colors.red,
    this.inactiveColor = Colors.grey,
    this.bgColor = Colors.white,
    this.elevation = 2,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _fav = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: widget.bgColor,
      shape: const CircleBorder(),
      elevation: widget.elevation,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          setState(() => _fav = !_fav);
          widget.onChanged?.call(_fav);
        },
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
            child: Icon(
              _fav ? Icons.favorite : Icons.favorite_border,
              key: ValueKey(_fav),
              color: _fav ? widget.activeColor : widget.inactiveColor,
              size: widget.size,
            ),
          ),
        ),
      ),
    );
  }
}
