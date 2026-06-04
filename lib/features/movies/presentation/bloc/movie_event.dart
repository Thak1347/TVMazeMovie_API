import 'package:equatable/equatable.dart';

abstract class MovieEvent extends Equatable {
  const MovieEvent();

  @override
  List<Object?> get props => [];
}

class GetMovies extends MovieEvent {
  final int page;
  final bool isRefresh;

  GetMovies({this.page = 0, this.isRefresh = false});


  @override
  List<Object?> get props => [page, isRefresh];


}

class LoadMoreMovies extends MovieEvent {}

class RefreshMovies extends MovieEvent {}