import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/widgets/network_image_view.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';

/// Screen 2 card: image + 3 attributes (title, date, copyright).
class ApodCard extends StatelessWidget {
  final ApodItem item;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  const ApodCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: NetworkImageView(url: item.imageUrl),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Row(children: [
                        const Icon(Icons.calendar_today, size: 16),
                        const SizedBox(width: 6),
                        Text(item.date),
                      ]),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.copyright, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(item.copyright,
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ]),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.redAccent : null,
                  ),
                  onPressed: onFavoritePressed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
