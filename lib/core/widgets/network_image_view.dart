import 'package:flutter/material.dart';

class NetworkImageView extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;

  const NetworkImageView({super.key, required this.url, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    final Widget placeholder = Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Icon(Icons.image_not_supported_outlined),
    );
    if (url.isEmpty) return placeholder;
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => placeholder,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : SizedBox(
              width: width,
              height: height,
              child: const Center(child: CircularProgressIndicator()),
            ),
    );
  }
}
