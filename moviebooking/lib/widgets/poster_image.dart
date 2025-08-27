import 'package:flutter/material.dart';

class PosterImage extends StatelessWidget {
  const PosterImage({super.key, required this.src, this.fit = BoxFit.cover});

  final String src;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final bool isAsset = src.startsWith('assets/');
    final Widget image = isAsset
        ? Image.asset(src, fit: fit, width: double.infinity)
        : Image.network(src, fit: fit, width: double.infinity);
    return image;
  }
}


