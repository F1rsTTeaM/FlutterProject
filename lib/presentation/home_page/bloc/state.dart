import '../../../domain/models/card.dart';
import 'package:equatable/equatable.dart';

class HomeState extends Equatable {
  final List<CardData>? jokes;
  final String searchQuery;
  final bool isLoading;
  final String? error;

  const HomeState({
    this.jokes,
    this.searchQuery = '',
    this.isLoading = false,
    this.error,
  });

  List<CardData> get filteredJokes {
    if (jokes == null) return [];
    if (searchQuery.isEmpty) return jokes!;

    return jokes!.where((joke) =>
    joke.text.toLowerCase().contains(searchQuery.toLowerCase()) ||
        joke.description.toLowerCase().contains(searchQuery.toLowerCase()) ||
        joke.id.toLowerCase().contains(searchQuery.toLowerCase())
    ).toList();
  }

  HomeState copyWith({
    List<CardData>? jokes,
    String? searchQuery,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      jokes: jokes ?? this.jokes,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [jokes, searchQuery, isLoading, error];
}