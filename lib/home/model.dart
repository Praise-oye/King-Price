class PokemonData{
  final String name;
  final String image;
  final String fullImage;
  final String description;
  final Map<String, int> stats; 
  final String type;

  PokemonData( {required this.name, required this.image,required this.fullImage, required this.description,required this.stats,required this.type,});
}