import 'package:flutter/material.dart';

class Pokemon {
  final String name;
  final String number;
  final String imageUrl;
  final Color color;
  final String type;
  final String description;
  final double height;
  final double weight;
  final int hp;
  final int attack;
  final int defense;
  final int speed;
  final String moves;

  Pokemon({
    required this.name,
    required this.number,
    required this.imageUrl,
    required this.color,
    required this.type,
    required this.description,
    required this.height,
    required this.weight,
    required this.hp,
    required this.attack,
    required this.defense,
    required this.speed,
    required this.moves,
  });
}
