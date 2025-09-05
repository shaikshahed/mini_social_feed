import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme.dart';
import 'core/connectivity_cubit.dart';
import 'data/api/api_client.dart';
import 'data/cache/hive_cache.dart';
import 'data/repositories/feed_repository_impl.dart';
import 'domain/usecases/get_posts.dart';
import 'domain/usecases/toggle_like.dart';
import 'presentation/bloc/feed_bloc.dart';
import 'presentation/bloc/feed_event.dart';
import 'presentation/pages/feed_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final hive = HiveCache();
  await hive.init();

  final repo = FeedRepositoryImpl(ApiClient(), hive);

  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final FeedRepositoryImpl repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ConnectivityCubit(Connectivity())),
        BlocProvider(create: (_) => FeedBloc(
          getPosts: GetPostsUseCase(repo),
          toggleLike: ToggleLikeUseCase(repo),
        )..add(LoadInitial())),
      ],
      child: MaterialApp(
        title: 'Mini Social Feed',
        theme: lightTheme(),
        darkTheme: darkTheme(),
        themeMode: ThemeMode.system,
        home: const FeedPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
