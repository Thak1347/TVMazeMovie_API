import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tvmazemovieapp/features/movies/domain/entities/movie.dart' show Movie;
import 'package:tvmazemovieapp/features/movies/domain/repositories/movie_repository.dart' show MovieRepository;


// Events
abstract class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object?> get props => [];
}

class SearchMovies extends SearchEvent {
  final String query;
  const SearchMovies(this.query);
  @override
  List<Object?> get props => [query];
}

class ClearSearch extends SearchEvent {}

// States
abstract class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<Movie> movies;
  const SearchLoaded(this.movies);
  @override
  List<Object?> get props => [movies];
}

class SearchError extends SearchState {
  final String message;
  const SearchError(this.message);
  @override
  List<Object?> get props => [message];
}

class SearchEmpty extends SearchState {}

// BLoC
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final MovieRepository repository;

  SearchBloc(this.repository) : super(SearchInitial()) {
    on<SearchMovies>(_onSearchMovies);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onSearchMovies(
    SearchMovies event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchEmpty());
      return;
    }

    emit(SearchLoading());

    final result = await repository.searchMovies(event.query);
    result.fold((error) => emit(SearchError(error)), (movies) {
      if (movies.isEmpty) {
        emit(SearchEmpty());
      } else {
        emit(SearchLoaded(movies));
      }
    });
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(SearchInitial());
  }
}
