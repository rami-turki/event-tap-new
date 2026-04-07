import 'package:dio/dio.dart';
import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/core/network/dio_consumer.dart';
import 'package:event_tap/features/auth/data/datasources/remote_login_data_source.dart';
import 'package:event_tap/features/auth/data/datasources/remote_register_data_source.dart';
import 'package:event_tap/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:event_tap/features/auth/domain/repositories/base_auth_repo.dart';
import 'package:event_tap/features/auth/domain/usecases/login_use_case.dart';
import 'package:event_tap/features/auth/domain/usecases/register_use_case.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/followers/data/datasoruce/local_popular_follower.dart';
import 'package:event_tap/features/followers/domain/usecase/refresh_popular_follower_use_case.dart';
import 'package:event_tap/features/home/data/datasources/local_categories_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_notifications_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_private_event_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_public_events_data_source.dart';
import 'package:event_tap/features/home/data/datasources/remote_public_events.dart';
import 'package:event_tap/features/home/data/datasources/remote_private_events.dart';
import 'package:event_tap/features/home/data/datasources/remote_categories.dart';
import 'package:event_tap/features/home/data/datasources/remote_notifications.dart';
import 'package:event_tap/features/home/data/repositories/home_repo_impl.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';
import 'package:event_tap/features/home/domain/usecases/get_public_event_usecase.dart';
import 'package:event_tap/features/home/domain/usecases/get_private_event_usecase.dart';
import 'package:event_tap/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_notifications_use_case.dart';
import 'package:event_tap/features/home/domain/usecases/get_notifications_use_case.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_categories_use_case.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_private_events_use_case.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Notifications/notifications_bloc.dart';
import 'package:event_tap/features/favorites/data/datasoruces/remote_favotie_data_source.dart';
import 'package:event_tap/features/favorites/data/repositories/favorite_repositores_impl.dart';
import 'package:event_tap/features/favorites/domain/repositories/base_favorite_repo.dart';
import 'package:event_tap/features/favorites/domain/use case/toggle_favorite.dart';
import 'package:event_tap/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:event_tap/features/followers/data/datasoruce/remote_popular_followers.dart';
import 'package:event_tap/features/followers/data/repositories/followes_repo_impl.dart';
import 'package:event_tap/features/followers/domain/repositories/base_followers_repo.dart';
import 'package:event_tap/features/followers/domain/usecase/get_popular_followers.dart';
import 'package:event_tap/features/followers/presentation/bloc/followers_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
  // shared preferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // cache helper
  sl.registerLazySingleton<CacheHelper>(
    () => CacheHelper(sharedPreferences: sl()),
  );

  // dio
  sl.registerLazySingleton<Dio>(() => Dio());

  // api consumer
  sl.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(dio: sl(), cacheHelper: sl()),
  );

  // base auth repo
  sl.registerLazySingleton<BaseAuthRepo>(
    () => AuthRepoImpl(
      remoteLoginDataSource: sl(),
      remoteRegisterDataSource: sl(),
    ),
  );

  // base home repo
  sl.registerLazySingleton<BaseHomeRepo>(
    () => HomeRepoImpl(
      localNotificationsDataSource: sl(),
      localCategoriesDataSource: sl(),
      localPublicEventsDataSource: sl(),
      localPrivateEventDataSource: sl(),
      remotePrivateEvents: sl(),
      remotePublicEvents: sl(),
      remoteCategories: sl(),
      remoteNotifications: sl(),
    ),
  );
  // local notifications
  sl.registerLazySingleton(
    () => LocalNotificationsDataSource(cacheHelper: sl()),
  );
  // local categories
  sl.registerLazySingleton(() => LocalCategoriesDataSource(cacheHelper: sl()));
  // local public events
  sl.registerLazySingleton(
    () => LocalPublicEventsDataSource(cacheHelper: sl()),
  );
  // local private events
  sl.registerLazySingleton(
    () => LocalPrivateEventDataSource(cacheHelper: sl()),
  );
  //remote public events
  sl.registerLazySingleton(() => RemotePublicEvents(api: sl()));
  //remote private events
  sl.registerLazySingleton(() => RemotePrivateEvents(api: sl()));
  //remote categories
  sl.registerLazySingleton(() => RemoteCategories(api: sl()));
  //remote notifications
  sl.registerLazySingleton(() => RemoteNotifications(api: sl()));
  // remote login
  sl.registerLazySingleton(() => RemoteLoginDataSource(api: sl()));
  // remote register
  sl.registerLazySingleton(() => RemoteRegisterDataSource(api: sl()));

  // remote popular followers
  sl.registerLazySingleton(() => RemotePopularFollowers(api: sl()));
  sl.registerLazySingleton<BaseFollowersRepo>(
    () => FollowesRepoImpl(
      remotePopularFollowers: sl(),
      localPopularFollower: sl(),
    ),
  );
  // local popular followers
  sl.registerLazySingleton(() => LocalPopularFollower(cacheHelper: sl()));
  //get public event usecase
  sl.registerLazySingleton(() => GetPublicEventUsecase(repo: sl()));
  //get private event usecase
  sl.registerLazySingleton(() => GetPrivateEventUsecase(repo: sl()));
  // get popular follwoers usecase
  sl.registerLazySingleton(() => GetPopularFollowersUseCase(repo: sl()));
  //get categories usecase
  sl.registerLazySingleton(() => GetCategoriesUsecase(repo: sl()));
  // favorites
  sl.registerLazySingleton(() => RemoteFavotieDataSource(api: sl()));
  sl.registerLazySingleton<BaseFavoriteRepo>(
    () => FavoriteRepositoriesImpl(remoteFavotieDataSource: sl()),
  );
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(repo: sl()));

  //get notifications usecase
  sl.registerLazySingleton(() => GetNotificationsUseCase(repo: sl()));
  // refresh notifications usecase
  sl.registerLazySingleton(() => RefreshNotificationsUseCase(repo: sl()));
  // register use case
  sl.registerLazySingleton(() => RegisterUseCase(baseAuthRepo: sl()));

  // login use case
  sl.registerLazySingleton(() => LoginUseCase(baseAuthRepo: sl()));

  // public events bloc
  sl.registerFactory<PublicEventsBloc>(
    () => PublicEventsBloc(getPublicEventUsecase: sl()),
  );
  // followers bloc
  sl.registerFactory<FollowersBloc>(
    () => FollowersBloc(
      getPopularFollowersUseCase: sl(),
      refreshPopularFollowerUseCase: sl(),
    ),
  );

  // refresh popular followers use case
  sl.registerLazySingleton(() => RefreshPopularFollowerUseCase(repo: sl()));
  // private events bloc
  sl.registerFactory<PrivateEventsBloc>(
    () => PrivateEventsBloc(
      getPrivateEventUsecase: sl(),
      refreshPrivateEventsUseCase: sl(),
    ),
  );
  // refresh private events use case
  sl.registerLazySingleton(() => RefreshPrivateEventsUseCase(repo: sl()));
  // categories bloc
  sl.registerFactory<CategoriesBloc>(
    () => CategoriesBloc(
      getCategoriesUsecase: sl(),
      refreshCategoriesUseCase: sl(),
    ),
  );
  // refresh categories use case
  sl.registerLazySingleton(() => RefreshCategoriesUseCase(repo: sl()));
  // favorite bloc
  sl.registerFactory<FavoriteBloc>(
    () => FavoriteBloc(toggleFavoriteUseCase: sl()),
  );
  // notifications bloc
  sl.registerFactory<NotificationsBloc>(
    () => NotificationsBloc(
      getNotificationsUseCase: sl(),
      refreshNotificationsUseCase: sl(),
    ),
  );
  // auth (login, register, session — single bloc)
  sl.registerLazySingleton<AuthBloc>(
    () =>
        AuthBloc(loginUseCase: sl(), registerUseCase: sl(), cacheHelper: sl()),
  );
}
