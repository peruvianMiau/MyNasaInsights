import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/widgets/network_image_view.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_view_model.dart';

/// Screen 3: image + 2 attributes different from screen 2
/// (explanation and media type).
class FavoritesPage extends StatelessWidget {
  final FavoritesViewModel viewModel;

  const FavoritesPage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, child) {
          if (viewModel.errorMessage != null) {
            return Center(child: Text(viewModel.errorMessage!));
          }
          if (viewModel.favorites.isEmpty) {
            return const Center(child: Text('You have no favorites yet'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: viewModel.favorites.length,
            itemBuilder: (context, index) {
              final item = viewModel.favorites[index];
              return Dismissible(
                key: ValueKey(item.date),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.delete),
                ),
                onDismissed: (_) => viewModel.removeFavorite(item.date),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NetworkImageView(url: item.imageUrl, width: 110, height: 130),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Chip(
                                avatar: Icon(
                                  item.mediaType == 'image'
                                      ? Icons.image
                                      : Icons.play_circle,
                                  size: 18,
                                ),
                                label: Text(item.mediaType),
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.explanation,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Remove from favorites',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => viewModel.removeFavorite(item.date),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
