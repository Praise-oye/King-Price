part of 'home_bloc.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedState extends HomeState {
  final List<PokemonData> pokemons;
  final List<PokemonData> favorites;
  final int currentPage;
  final int totalPages;
  final bool isDark;

  const HomeLoadedState({
    required this.favorites,
    required this.pokemons,
    required this.currentPage,
    required this.totalPages,
    this.isDark = false
  });

  @override
  List<Object> get props => [pokemons, currentPage, totalPages, favorites, isDark];
}

class HomeFailedState extends HomeState {
  final String message;

 const HomeFailedState({required this.message});
 @override
  List<Object> get props => [message];
}

class HomeFavoritesState extends HomeState {
  final List<PokemonData> favorites;

  const HomeFavoritesState({required this.favorites});

  @override
  List<Object> get props => [favorites];
}


class ThemeState extends HomeState {
  final ThemeData themeData;
  final bool isDark;

  const ThemeState({required this.themeData, required this.isDark});
}