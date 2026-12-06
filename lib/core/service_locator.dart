import 'package:get_it/get_it.dart';
import 'package:my_nasa_insights/features/apod/application/get_apod_items_use_case.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_repository.dart';
import 'package:my_nasa_insights/features/apod/infrastructure/apod_repository_impl.dart';
import 'package:my_nasa_insights/features/apod/infrastructure/remote/apod_api.dart';
import 'package:my_nasa_insights/features/apod/presentation/apod_page.dart';
import 'package:my_nasa_insights/features/apod/presentation/apod_view_model.dart';
import 'package:my_nasa_insights/features/favorites/application/add_favorite_use_case.dart';
import 'package:my_nasa_insights/features/favorites/application/get_favorites_use_case.dart';
import 'package:my_nasa_insights/features/favorites/application/remove_favorite_use_case.dart';
import 'package:my_nasa_insights/features/favorites/domain/favorite_repository.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/local/app_database.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_page.dart';
import 'package:my_nasa_insights/features/favorites/presentation/favorites_view_model.dart';
import 'package:my_nasa_insights/features/home/application/get_assigned_api_use_case.dart';
import 'package:my_nasa_insights/features/home/presentation/home_page.dart';
import 'package:my_nasa_insights/features/home/presentation/home_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Home
  getIt.registerLazySingleton<GetAssignedApiUseCase>(
    () => const GetAssignedApiUseCase(),
  );
  getIt.registerFactory<HomeViewModel>(
    () => HomeViewModel(getAssignedApi: getIt<GetAssignedApiUseCase>()),
  );
  getIt.registerFactory<HomePage>(
    () => HomePage(
      viewModel: getIt<HomeViewModel>(),
      favoritesViewModel: getIt<FavoritesViewModel>(),
    ),
  );

  // APOD
  getIt.registerLazySingleton<ApodApi>(() => ApodApi());
  getIt.registerLazySingleton<ApodRepository>(
    () => ApodRepositoryImpl(api: getIt<ApodApi>()),
  );
  getIt.registerLazySingleton<GetApodItemsUseCase>(
    () => GetApodItemsUseCase(repository: getIt<ApodRepository>()),
  );
  getIt.registerLazySingleton<ApodViewModel>(
    () => ApodViewModel(getApodItems: getIt<GetApodItemsUseCase>()),
  );
  getIt.registerFactory<ApodPage>(
    () => ApodPage(
      viewModel: getIt<ApodViewModel>(),
      favoritesViewModel: getIt<FavoritesViewModel>(),
    ),
  );

  // Favorites
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<AddFavoriteUseCase>(
    () => AddFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<FavoritesViewModel>(
    () => FavoritesViewModel(
      getFavorites: getIt<GetFavoritesUseCase>(),
      addFavorite: getIt<AddFavoriteUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );
  getIt.registerFactory<FavoritesPage>(
    () => FavoritesPage(viewModel: getIt<FavoritesViewModel>()),
  );
}
