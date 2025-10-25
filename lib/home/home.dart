import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kingprice/home/bloc/home_bloc.dart';
import 'package:kingprice/home/favourite.dart';
import 'package:kingprice/pokemonDetails/details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(HomeFetchPokemonsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokemon"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<HomeBloc>(),
                    child: const FavoritesScreen(),
                  ),
                ),
              );
            },
          ),
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              bool isDark = false;
              if (state is HomeLoadedState) isDark = state.isDark;

              return IconButton(
                icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                onPressed: () {
                  context.read<HomeBloc>().add(ToggleThemeEvent());
                },
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeLoadedState) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  TextField(
                    controller: searchController,
                    onChanged: (query) {
                      context.read<HomeBloc>().add(
                        HomeSearchPokemonEvent(query: query),
                      );
                    },
                    decoration: const InputDecoration(
                      hintText: "Search...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.pokemons.length,
                      itemBuilder: (context, index) {
                        final pokemon = state.pokemons[index];
                        final isFavourite = state.favorites.any(
                          (fav) => fav.name == pokemon.name,
                        );
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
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
                            trailing: IconButton(
                              icon: Icon(
                                isFavourite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavourite ? Colors.red : Colors.grey,
                              ),
                              onPressed: () {
                                context.read<HomeBloc>().add(
                                  HomeToggleFavouriteEvent(pokemon: pokemon),
                                );
                              },
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PokemonDetails(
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
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: state.currentPage > 1
                            ? () {
                                context.read<HomeBloc>().add(
                                  HomePageChangeEvent(
                                    newPage: state.currentPage - 1,
                                  ),
                                );
                              }
                            : null,
                        icon: const Icon(Icons.arrow_back),
                      ),
                      Text(
                        "Page ${state.currentPage} of ${state.totalPages}",
                      ),
                      IconButton(
                        onPressed: state.currentPage < state.totalPages
                            ? () {
                                context.read<HomeBloc>().add(
                                  HomePageChangeEvent(
                                    newPage: state.currentPage + 1,
                                  ),
                                );
                              }
                            : null,
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                ],
              ),
            );
          } else if (state is HomeFailedState) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
