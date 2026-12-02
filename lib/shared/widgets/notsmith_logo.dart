import 'package:flutter/material.dart';

/// Notsmith anvil + quill mark.
///
/// Uses the compact asset for small UI slots (app bars, chips) and the large
/// asset for empty states, so the image stays crisp without decoding a large
/// bitmap for a tiny icon.
class NotsmithLogo extends StatelessWidget {
  final double size;

  const NotsmithLogo({super.key, this.size = 96});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      size <= 64
          ? 'assets/images/notsmith_mark.png'
          : 'assets/images/notsmith_logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'Notsmith',
    );
  }
}
