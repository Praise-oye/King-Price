part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class HomeFetchPokemonsEvent extends HomeEvent {}

class HomeSearchPokemonEvent extends HomeEvent {
  final String query;

  const HomeSearchPokemonEvent({required this.query});

  @override
  List<Object> get props => [query];
}

class HomePageChangeEvent extends HomeEvent {
  final int newPage;

  const HomePageChangeEvent({required this.newPage});

  @override
  List<Object> get props => [newPage];
}

class HomeToggleFavouriteEvent extends HomeEvent {
  final PokemonData pokemon;

  const HomeToggleFavouriteEvent({required this.pokemon});
  @override
  List<Object> get props => [pokemon];
}

class HomeNavigateToFavouritesEvent extends HomeEvent{
  
}

class ToggleThemeEvent extends HomeEvent {}