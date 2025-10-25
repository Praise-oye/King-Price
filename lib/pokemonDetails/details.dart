import 'package:flutter/material.dart';

class PokemonDetails extends StatelessWidget {
  final String name;
  final String fullImage;
  final String description;
  final Map<String, int> stats;
  final String type;
  const PokemonDetails({
    super.key,
    required this.name,
    required this.fullImage,
    required this.description,
    required this.stats,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar:AppBar(title: Text(name),) ,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)
                ),
                child:  Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.network(fullImage,
                  fit: BoxFit.contain,
                  height: 200,
                  ),
                ), 
              ),
              const SizedBox(height: 16,),
             
              Row(
                children: [
                  Text("Type: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(type, style: TextStyle(fontSize: 16),)
                 
                ],
              ),
               const SizedBox(height: 16,),

               Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),

                ),
                color: Theme.of(context).cardColor,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text("Description: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(description, style: TextStyle(fontSize: 16),)
                    ],
                  ),
                ),
               ),
                const SizedBox(height: 16,),

               Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),

                ),
                color: Theme.of(context).cardColor,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text("Stats: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),

                      ...stats.entries.map((entry) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(entry.key.toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold),),
                            Text(entry.value.toString())
                          ],
                        ),
                      ))
                 
                    ],
                  ),
                ),
               )
            ],
          ),
        ),
      ),
    );
  }
}
