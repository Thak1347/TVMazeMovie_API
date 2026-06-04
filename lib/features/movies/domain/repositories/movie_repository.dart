import 'package:dartz/dartz.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/cast_member.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/episode.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/movie.dart';

abstract class MovieRepository {
  Future<Either<String, List<Movie>>> getMovies({required int page});
  Future<Either<String, List<Movie>>> searchMovies(String query);
  Future<Either<String, Movie>> getMovieDetails(int id);
  Future<Either<String, List<CastMember>>> getMovieCast(int id);
  Future<Either<String, List<Episode>>> getMovieEpisodes(int id);
}
