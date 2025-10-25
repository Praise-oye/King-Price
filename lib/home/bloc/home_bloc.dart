import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kingprice/home/model.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {});
    on<HomeFetchPokemonsEvent>(homeFetchPokemons);
    on<HomeSearchPokemonEvent>(homeSearchPokemon);
    on<HomePageChangeEvent>(homePageChangeEvent);
    on<HomeToggleFavouriteEvent>(homeToggleFavourite);
    on<HomeNavigateToFavouritesEvent>(homeNavigateToFavourites);
    on<ToggleThemeEvent>(toggleTheme);
  }

  List<PokemonData> pokemonData = [];
  List<PokemonData> filteredPokemonData = [];
  List<PokemonData> favorites = [];

  int currentPage = 1;
  int limit = 20;
  int totalCount = 0;
  bool isLoading = false;
  bool isDark = false;

  FutureOr<void> homeFetchPokemons(
    HomeFetchPokemonsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    try {
      final offset = (currentPage - 1) * limit;
      final response = await http.get(
        Uri.parse("https://pokeapi.co/api/v2/pokemon?limit=$limit&offset=$offset"),
      );

      if (response.statusCode != 200) {
        emit(HomeFailedState(message: "Failed to fetch Pokemons"));
        return;
      }

      final jsonData = jsonDecode(response.body);
      totalCount = jsonData["count"] ?? 0;

      pokemonData.clear();
      filteredPokemonData.clear();

      for (var each in jsonData['results']) {
        final detailResponse = await http.get(Uri.parse(each["url"]));
        if (detailResponse.statusCode != 200) continue;

        final detailsData = jsonDecode(detailResponse.body);
        final pokemon = PokemonData(
          name: detailsData["name"] ?? 'Unknown',
          image: detailsData["sprites"]["front_default"] ?? '',
          fullImage:
              detailsData["sprites"]?["other"]?["official-artwork"]?["front_default"] ??
              '',
          description:
              (detailsData["abilities"] as List?)
                  ?.map((a) => a["ability"]["name"])
                  .join(", ") ??
              'No abilities',
          stats:
              (detailsData["stats"] as List?)?.fold<Map<String, int>>({}, (
                map,
                stat,
              ) {
                map[stat["stat"]["name"]] = stat["base_stat"];
                return map;
              }) ??
              {},
          type:
              (detailsData["types"] as List?)
                  ?.map((t) => t["type"]["name"])
                  .join(", ") ??
              'Unknown',
        );
        pokemonData.add(pokemon);
      }
      filteredPokemonData = List.from(pokemonData);

      emit(
        HomeLoadedState(
          favorites: favorites,
          pokemons: filteredPokemonData,
          currentPage: currentPage,
          totalPages: (totalCount / limit).ceil(),
        ),
      );
    } catch (e) {
      emit(HomeFailedState(message: e.toString()));
    }
  }

  FutureOr<void> homeSearchPokemon(
    HomeSearchPokemonEvent event,
    Emitter<HomeState> emit,
  ) {
    final query = event.query.toLowerCase();

    filteredPokemonData = query.isEmpty
        ? List.from(pokemonData)
        : pokemonData.where((p) => p.name.toLowerCase().contains(query)).toList();

    emit(
      HomeLoadedState(
        pokemons: filteredPokemonData,
        currentPage: currentPage,
        totalPages: (totalCount / limit).ceil(),
        favorites: favorites,
      ),
    );
  }

  FutureOr<void> homePageChangeEvent(
    HomePageChangeEvent event,
    Emitter<HomeState> emit,
  ) {
    currentPage = event.newPage;
    add(HomeFetchPokemonsEvent());
  }

  FutureOr<void> homeToggleFavourite(
    HomeToggleFavouriteEvent event,
    Emitter<HomeState> emit,
  ) {
    final updatedFavorites = List<PokemonData>.from(favorites);

    if (updatedFavorites.any((p) => p.name == event.pokemon.name)) {
      updatedFavorites.removeWhere((p) => p.name == event.pokemon.name);
    } else {
      updatedFavorites.add(event.pokemon);
    }

    favorites = updatedFavorites;

    emit(
      HomeLoadedState(
        pokemons: List.from(filteredPokemonData),
        favorites: updatedFavorites,
        currentPage: currentPage,
        totalPages: (totalCount / limit).ceil(),
      ),
    );
  }

  FutureOr<void> homeNavigateToFavourites(
    HomeNavigateToFavouritesEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(HomeFavoritesState(favorites: favorites));
  }

 FutureOr<void> toggleTheme(ToggleThemeEvent event, Emitter<HomeState> emit) {
  if (state is HomeLoadedState) {
    final currentState = state as HomeLoadedState;

    emit(
      HomeLoadedState(
        pokemons: currentState.pokemons,
        favorites: currentState.favorites,
        currentPage: currentState.currentPage,
        totalPages: currentState.totalPages,
        isDark: !currentState.isDark, 
      ),
    );
  }
}


}
