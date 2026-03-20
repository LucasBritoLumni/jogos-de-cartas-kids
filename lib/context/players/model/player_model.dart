import 'dart:convert';

import 'package:flutter/widgets.dart';

class PlayerModel {
  int id;
  String name;
  int score;
  Color color;

  PlayerModel({
    required this.id,
    required this.name,
    required this.score,
    required this.color,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'score': score,
      'color': color.value,
    };
  }

  factory PlayerModel.fromMap(Map<String, dynamic> map) {
    return PlayerModel(
      id: map['id'] as int,
      name: map['name'] as String,
      score: map['score'] as int,
      color: Color(map['color'] as int),
    );
  }

  int compareTo(PlayerModel other) {
    // Inverte a comparação para ordenar em ordem decrescente
    return other.score.compareTo(score);
  }

  String toJson() => json.encode(toMap());

  factory PlayerModel.fromJson(String source) =>
      PlayerModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
