import 'package:dartz/dartz.dart';
import 'package:tvmazemovieapp/features/movies/data/datasource/movie_remote_datasource.dart';
import 'package:tvmazemovieapp/features/movies/data/models/cast_model.dart';
import 'package:tvmazemovieapp/features/movies/data/models/episode_model.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/cast_member.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/episode.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/movie.dart';
import 'package:tvmazemovieapp/features/movies/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<String, List<Movie>>> getMovies({required int page}) async {
    try {
      final movies = await remoteDataSource.getMovies(page);
      return Right(
        movies
            .map(
              (model) => Movie(
                id: model.id,
                name: model.name,
                imageUrl: model.image?.medium,
                rating: model.rating?.average ?? 0.0,
                summary: model.summary ?? '',
                genres: model.genres,
                premiered: model.premiered,
                language: model.language,
                runtime: model.runtime,
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Movie>>> searchMovies(String query) async {
    try {
      final movies = await remoteDataSource.searchMovies(query);
      return Right(
        movies
            .map(
              (model) => Movie(
                id: model.id,
                name: model.name,
                imageUrl: model.image?.medium,
                rating: model.rating?.average ?? 0.0,
                summary: model.summary ?? '',
                genres: model.genres,
                premiered: model.premiered,
                language: model.language,
                runtime: model.runtime,
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Movie>> getMovieDetails(int id) async {
    try {
      final movie = await remoteDataSource.getMovieDetails(id);
      return Right(
        Movie(
          id: movie.id,
          name: movie.name,
          imageUrl: movie.image?.original ?? movie.image?.medium,
          rating: movie.rating?.average ?? 0.0,
          summary: movie.summary ?? '',
          genres: movie.genres,
          premiered: movie.premiered,
          language: movie.language,
          runtime: movie.runtime,
        ),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<CastMember>>> getMovieCast(int id) async {
    try {
      final cast = await remoteDataSource.getMovieCast(id);
      return Right(
        cast
            .map(
              (model) => CastMember(
                id: model.id,
                name: model.name,
                imageUrl: model.imageUrl,
                role: model.characterName,
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Episode>>> getMovieEpisodes(int id) async {
    try {
      final episodes = await remoteDataSource.getMovieEpisodes(id);
      return Right(
        episodes
            .map(
              (model) => Episode(
                id: model.id,
                name: model.name,
                season: model.season,
                number: model.number,
                summary: model.summary,
                airdate: model.airdate,
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }
}
