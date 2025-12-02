// main_screen.dart

import 'package:flutter/material.dart';
import 'custom_input.dart';
import 'custom_button.dart';
import 'local_pokemon_data.dart';
import 'pokemon_detail_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final TextEditingController searchController = TextEditingController();
  Map<String, dynamic>? foundPokemon;

  void buscarPokemon() {
    final name = searchController.text.toLowerCase();

    final result = pokemons.firstWhere(
      (p) => p["name"] == name,
      orElse: () => {},
    );

    setState(() {
      foundPokemon = result.isNotEmpty ? result : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokedex"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomInput(
              text: "Buscar Pokémon",
              controller: searchController,
              label: "Nombre del Pokémon",
              isPassword: false,
            ),
          ),

          const SizedBox(height: 10),

          CustomButton(
            texto: "Buscar",
            onPressed: buscarPokemon,
          ),

          const SizedBox(height: 20),

          if (foundPokemon != null)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PokemonDetailScreen(pokemon: foundPokemon!),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                child: Column(
                  children: [
                    Image.asset(
                      foundPokemon!["image"],
                      height: 150,
                    ),
                    Text(
                      foundPokemon!["name"].toString().toUpperCase(),
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text("Tipo: ${foundPokemon!["type"]}"),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

          if (foundPokemon == null && searchController.text.isNotEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Pokémon no encontrado",
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            ),
        ],
      ),
    );
  }
}
