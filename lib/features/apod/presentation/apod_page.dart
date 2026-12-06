import 'package:flutter/material.dart';
import 'package:my_nasa_insights/features/apod/presentation/apod_card.dart';
import 'package:my_nasa_insights/features/apod/presentation/apod_view_model.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_view_model.dart';

class ApodPage extends StatefulWidget {
  final ApodViewModel viewModel;
  final FavoritesViewModel favoritesViewModel;

  const ApodPage({
    super.key,
    required this.viewModel,
    required this.favoritesViewModel,
  });

  @override
  State<ApodPage> createState() => _ApodPageState();
}

class _ApodPageState extends State<ApodPage> {
  @override
  void initState() {
    super.initState();
    if (widget.viewModel.items.isEmpty) widget.viewModel.loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Astronomy Picture of the Day')),
      body: ListenableBuilder(
        listenable: Listenable.merge([widget.viewModel, widget.favoritesViewModel]),
        builder: (context, child) {
          if (widget.viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (widget.viewModel.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.viewModel.errorMessage!),
                  const SizedBox(height: 12),
                  FilledButton.tonal(
                    onPressed: widget.viewModel.loadItems,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: widget.viewModel.loadItems,
            child: ListView.builder(
              itemCount: widget.viewModel.items.length,
              itemBuilder: (context, index) {
                final item = widget.viewModel.items[index];
                return ApodCard(
                  item: item,
                  isFavorite: widget.favoritesViewModel.isFavorite(item.date),
                  onFavoritePressed: () =>
                      widget.favoritesViewModel.toggleFavorite(item),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
