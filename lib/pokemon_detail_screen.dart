import 'package:flutter/material.dart';

class PokemonDetailScreen extends StatelessWidget {
  final Map<String, dynamic> pokemon;

  const PokemonDetailScreen({super.key, required this.pokemon});

  Color getBackgroundColor(String type) {
    switch (type) {
      case "fire":
        return Colors.orange;
      case "water":
        return Colors.blue;
      case "grass":
        return Colors.green;
      case "electric":
        return Colors.yellow;
      case "normal":
        return Colors.brown;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = getBackgroundColor(pokemon["type"]);

    return Scaffold(
      backgroundColor: bgColor.withOpacity(0.3),
      appBar: AppBar(
        title: Text(pokemon["name"].toString().toUpperCase()),
        backgroundColor: bgColor,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset(
              pokemon["image"],
              height: 200,
            ),
            const SizedBox(height: 20),
            Text(
              "ID: ${pokemon["id"]}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Tipo: ${pokemon["type"]}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
