class CardModel {
  final String card;
  final int lvl;
  final String baralho;

  CardModel({
    required this.card,
    required this.lvl,
    required this.baralho,
  });

  factory CardModel.fromMap(Map<String, dynamic> map) {
    return CardModel(
      card: map['card'],
      lvl: map['lvl'],
      baralho: map['baralho'],
    );
  }
}

class GamesModel {
  final int id;
  final String name;
  final List<CardModel> free;
  final List<CardModel> premium;

  GamesModel({
    required this.id,
    required this.name,
    required this.free,
    required this.premium,
  });

  factory GamesModel.fromMap(Map<String, dynamic> map) {
    return GamesModel(
      id: map['id'],
      name: map['name'],
      free: List<CardModel>.from(map['free'].map((item) => CardModel.fromMap(item))),
      premium: List<CardModel>.from(map['premium'].map((item) => CardModel.fromMap(item))),
    );
  }
}