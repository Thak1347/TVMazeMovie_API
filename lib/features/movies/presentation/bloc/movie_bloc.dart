import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tvmazemovieapp/features/movies/domain/repositories/movie_repository.dart';
import 'movie_event.dart';
import 'movie_state.dart';


class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository repository;
  static const int _itemsPerPage = 20;

  MovieBloc(this.repository) : super(MovieInitial()) {
    on<GetMovies>(_onGetMovies);
    on<LoadMoreMovies>(_onLoadMoreMovies);
    on<RefreshMovies>(_onRefreshMovies);
  }

  Future<void> _onGetMovies(GetMovies event, Emitter<MovieState> emit) async {
    if (!event.isRefresh && state is MovieLoaded && event.page == 0) return;

    if (event.isRefresh) emit(MovieLoading());

    final result = await repository.getMovies(page: event.page);

    result.fold((error) => emit(MovieError(error)), (movies) {
      if (state is MovieLoaded && !event.isRefresh) {
        final currentState = state as MovieLoaded;
        emit(
          currentState.copyWith(
            movies: [...currentState.movies, ...movies],
            currentPage: event.page,
            hasReachedMax: movies.length < _itemsPerPage,
          ),
        );
      } else {
        emit(
          MovieLoaded(
            movies: movies,
            hasReachedMax: movies.length < _itemsPerPage,
            currentPage: event.page,
          ),
        );
      }
    });
  }

  Future<void> _onLoadMoreMovies(
    LoadMoreMovies event,
    Emitter<MovieState> emit,
  ) async {
    if (state is MovieLoaded) {
      final currentState = state as MovieLoaded;
      if (!currentState.hasReachedMax) {
        add(GetMovies(page: currentState.currentPage + 1));
      }
    }
  }

  Future<void> _onRefreshMovies(
    RefreshMovies event,
    Emitter<MovieState> emit,
  ) async {
    add(GetMovies(page: 0, isRefresh: true));
  }
}
