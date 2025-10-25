import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kingprice/home/bloc/home_bloc.dart';
import 'package:kingprice/pokemonDetails/details.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {    
          if (state is HomeLoadedState || state is HomeFavoritesState) {
            final favorites = state is HomeLoadedState
                ? state.favorites
                : (state as HomeFavoritesState).favorites;

            if (favorites.isEmpty) {
              return const Center(child: Text("No favorites yet"));
            }

            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final pokemon = favorites[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Image.network(
                      pokemon.image,
                      width: 50,
                      height: 50,
                    ),
                    title: Text(pokemon.name),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PokemonDetails(
                            name: pokemon.name,
                            fullImage: pokemon.fullImage,
                            description: pokemon.description,
                            stats: pokemon.stats,
                            type: pokemon.type,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
