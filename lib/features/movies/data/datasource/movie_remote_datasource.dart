import 'package:dio/dio.dart';
import 'package:tvmazemovieapp/core/constants/app_constants.dart';
import 'package:tvmazemovieapp/core/network/dio_client.dart';
import 'package:tvmazemovieapp/features/movies/data/models/cast_model.dart';
import 'package:tvmazemovieapp/features/movies/data/models/episode_model.dart';
import 'package:tvmazemovieapp/features/movies/data/models/movie_model.dart';

class MovieRemoteDataSource {
  final DioClient _dioClient;

  MovieRemoteDataSource(this._dioClient);

  Future<List<MovieModel>> getMovies(int page) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.showsEndpoint}?page=$page',
      );

      if (response.statusCode == 200) {
        return (response.data as List)
            .map((json) => MovieModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      throw Exception('Error fetching movies: $e');
    }
  }

  Future<List<MovieModel>> searchMovies(String query) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.searchEndpoint}?q=$query',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data
            .map((json) => SearchResponseModel.fromJson(json).show)
            .toList();
      } else {
        throw Exception('Failed to search movies');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }

  Future<MovieModel> getMovieDetails(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.showsEndpoint}/$id',
      );
      if (response.statusCode == 200) {
        return MovieModel.fromJson(response.data);
      } else {
        throw Exception('Error loading movie details');
      }
    } catch (e) {
      throw Exception('Error fetching movie details: $e');
    }
  }

  Future<List<CastModel>> getMovieCast(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.showsEndpoint}/$id${ApiConstants.castEndpoint}',
      );

      if (response.statusCode == 200) {
        return (response.data as List)
            .map((json) => CastModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load cast');
      }
    } catch (e) {
      throw Exception('Error fetching movie cast: $e');
    }
  }

  Future<List<EpisodeModel>> getMovieEpisodes(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.showsEndpoint}/$id${ApiConstants.episodesEndpoint}',
      );

      if (response.statusCode == 200) {
        return (response.data as List)
            .map((json) => EpisodeModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load episodes');
      }
    } catch (e) {
      throw Exception('Error fetching movie episodes: $e');
    }
  }
}
