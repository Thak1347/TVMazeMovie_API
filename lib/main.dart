import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tvmazemovieapp/features/movies/domain/repositories/movie_repository.dart';
import 'package:tvmazemovieapp/features/movies/domain/repositories/movie_repository_impl.dart';
import 'package:tvmazemovieapp/features/movies/presentation/bloc/movie_event.dart';
import 'core/theme/app_theme.dart';
import 'features/movies/presentation/pages/home_page.dart';
import 'features/movies/presentation/bloc/movie_bloc.dart';
import 'features/movies/presentation/bloc/search_bloc.dart';

import 'features/movies/data/datasource/movie_remote_datasource.dart';
import 'core/network/dio_client.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => DioClient()),
        RepositoryProvider(
          create: (context) => MovieRemoteDataSource(context.read<DioClient>()),
        ),
        RepositoryProvider<MovieRepository>(
          create: (context) =>
              MovieRepositoryImpl(context.read<MovieRemoteDataSource>()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                MovieBloc(context.read<MovieRepository>())..add(GetMovies()),
          ),
          BlocProvider(
            create: (context) => SearchBloc(context.read<MovieRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Movie App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark,
          home: const HomePage(),
        ),
      ),
    );
  }
}
