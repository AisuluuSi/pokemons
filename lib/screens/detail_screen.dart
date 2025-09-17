import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;
  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pokemon.color,
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              flex: 4,
              child: Stack(
                children: [

                  Positioned.fill(
                    child: Opacity(
                      opacity: 0.2,
                      child: Image.asset(
                        'assets/pokeball.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back,
                              color: Colors.white, size: 28),
                        ),
                        Text(
                          pokemon.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          pokemon.number,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),


                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Hero(
                      tag: pokemon.number,
                      child: Image.network(
                        pokemon.imageUrl,
                        height: 180,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(24)),
                  border: Border.fromBorderSide(
                    BorderSide(color: Colors.orange, width: 2),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 6),
                        decoration: BoxDecoration(
                          color: pokemon.color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          pokemon.type,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // About
                      const Text(
                        "About",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _aboutItem(Icons.monitor_weight,
                              "${pokemon.weight} kg", "Weight"),
                          _aboutItem(Icons.height,
                              "${pokemon.height} m", "Height"),
                          _aboutItem(Icons.flash_on,
                              "${pokemon.moves}", "Moves"),
                        ],
                      ),
                      const SizedBox(height: 16),


                      Text(
                        pokemon.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 20),


                      const Text(
                        "Base Stats",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),

                      _statRow("HP", pokemon.hp, pokemon.color),
                      _statRow("ATK", pokemon.attack, pokemon.color),
                      _statRow("DEF", pokemon.defense, pokemon.color),
                      _statRow("SPD", pokemon.speed, pokemon.color),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aboutItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 12)),
      ],
    );
  }

  Widget _statRow(String name, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(width: 50, child: Text(name,
              style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold))),
          SizedBox(
            width: 30,
            child: Text(value.toString(),
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: value / 100,
              color: color,
              backgroundColor: color.withOpacity(0.2),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}
