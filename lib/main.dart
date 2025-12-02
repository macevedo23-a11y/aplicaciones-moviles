import 'package:flutter/material.dart';

void main() {
  runApp(const PokedexApp());
}

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PokedexScreen(),
    );
  }
}

class Pokemon {
  final int id;
  final String name;

  Pokemon({required this.id, required this.name});

  // URL segura y fiable de la imagen (official-artwork en GitHub)
  String get imageUrl =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
}

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();
}

class _PokedexScreenState extends State<PokedexScreen> {
  List<Pokemon> pokemonList = [
    Pokemon(id: 304, name: "Aron"),
    Pokemon(id: 1, name: "Bulbasaur"),
    Pokemon(id: 12, name: "Butterfree"),
    Pokemon(id: 4, name: "Charmander"),
    Pokemon(id: 132, name: "Ditto"),
    Pokemon(id: 92, name: "Gastly"),
    Pokemon(id: 151, name: "Mew"),
    Pokemon(id: 25, name: "Pikachu"),
    Pokemon(id: 7, name: "Squirtle"),
  ];

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    List<Pokemon> filtered = pokemonList
        .where((p) => p.name.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: Column(
        children: [
          // Encabezado
          Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: const Color(0xFFE62829),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Pokédex",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // Barra de búsqueda
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      setState(() => searchText = value);
                    },
                    decoration: const InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Grid de Pokémon
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return PokemonCard(pokemon: filtered[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Por ahora solo mostramos un dialog con el nombre; puedes navegar a detalle
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(pokemon.name),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.network(
                  pokemon.imageUrl,
                  height: 120,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 80),
                  // placeholder: usando FrameBuilder para mostrar un indicador mientras carga
                  frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                    if (wasSynchronouslyLoaded || frame != null) {
                      return child;
                    }
                    return const SizedBox(
                      height: 120,
                      child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    );
                  },
                ),
                const SizedBox(height: 8),
                Text("#${pokemon.id.toString().padLeft(3, '0')}"),
                const SizedBox(height: 6),
                Text(pokemon.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cerrar"))
            ],
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "#${pokemon.id.toString().padLeft(3, '0')}",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 6),
            // Imagen segura por HTTPS
            Image.network(
              pokemon.imageUrl,
              width: 70,
              height: 70,
              // indicador mientras carga
              frameBuilder: (context, child, frame, wasSynced) {
                if (wasSynced || frame != null) return child;
                return const SizedBox(
                  width: 70,
                  height: 70,
                  child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                );
              },
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 48),
            ),
            const SizedBox(height: 10),
            Text(
              pokemon.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            )
          ],
        ),
      ),
    );
  }
}


