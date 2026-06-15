import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/movie_service.dart';
import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieService service;

  MovieBloc(this.service) : super(MovieInitial()) {
    on<FetchMovies>(_fetchMovies);
    on<SearchMovies>(_searchMovies);
  }

  Future<void> _fetchMovies(FetchMovies event, Emitter<MovieState> emit) async {
    emit(MovieLoading());

    try {
      final movies = await service.getTopRatedMovies();

      emit(MovieLoaded(movies));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }

  Future<void> _searchMovies(
    SearchMovies event,
    Emitter<MovieState> emit,
  ) async {
    emit(MovieLoading());

    try {
      final movies = await service.searchMovies(event.query);

      emit(MovieSearchLoaded(movies));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }
}
