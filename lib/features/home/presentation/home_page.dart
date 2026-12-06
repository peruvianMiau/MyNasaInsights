import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/constants/student_info.dart';
import 'package:my_nasa_insights/core/service_locator.dart';
import 'package:my_nasa_insights/features/apod/presentation/apod_page.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_page.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_view_model.dart';
import 'package:my_nasa_insights/features/home/presentation/home_view_model.dart';

class HomePage extends StatefulWidget {
  final HomeViewModel viewModel;
  final FavoritesViewModel favoritesViewModel;

  const HomePage({
    super.key,
    required this.viewModel,
    required this.favoritesViewModel,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    widget.favoritesViewModel.loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final result = widget.viewModel.assignedApi;

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                StudentInfo.coverAsset,
                height: 280,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 16,
                top: MediaQuery.of(context).padding.top + 12,
                child: Text(
                  'MyNasaInsights',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: const [Shadow(blurRadius: 8, color: Colors.black54)],
                  ),
                ),
              ),
              Positioned(
                bottom: -56,
                left: 0,
                right: 0,
                child: Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: scheme.surface,
                    child: CircleAvatar(
                      radius: 56,
                      backgroundImage: const AssetImage(StudentInfo.photoAsset),
                      onBackgroundImageError: (_, __) {},
                      child: null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 68),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Text(
                  widget.viewModel.fullName,
                  style: textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  'Student code: ${widget.viewModel.studentCode}',
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.rocket_launch),
                    title: const Text('Assigned API'),
                    subtitle: Text(result.message),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        icon: const Icon(Icons.travel_explore),
                        label: const Text('Show'),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => getIt<ApodPage>()),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.favorite),
                        label: const Text('Favorites'),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => getIt<FavoritesPage>()),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
