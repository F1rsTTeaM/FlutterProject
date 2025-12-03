import 'package:flutter_project/repositories/joke_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'events.dart';
import 'state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final JokeRepository repo;

  HomeBloc(this.repo) : super(const HomeState()) {
    on<HomeLoadDataEvent>(_onLoadData);
    on<HomeRefreshDataEvent>(_onRefreshData);
    on<HomeSearchEvent>(_onSearch);
    on<HomeClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onLoadData(
      HomeLoadDataEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final jokes = await repo.loadData();
      emit(state.copyWith(
        jokes: jokes,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Ошибка загрузки: $e',
      ));
    }
  }

  Future<void> _onRefreshData(
      HomeRefreshDataEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final jokes = await repo.loadData();
      emit(state.copyWith(
        jokes: jokes,
        isLoading: false,
        searchQuery: '',
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Ошибка обновления: $e',
      ));
    }
  }

  void _onSearch(HomeSearchEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }

  void _onClearSearch(HomeClearSearchEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(searchQuery: ''));
  }
}