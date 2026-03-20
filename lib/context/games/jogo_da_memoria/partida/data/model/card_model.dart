class CardModel {
  final String id;
  final String titulo;
  final String categoria;
  bool isVisible;
  bool isMatched;

  CardModel({
    required this.id,
    required this.titulo,
    required this.categoria,
    this.isVisible = false,
    this.isMatched = false,
  });

  factory CardModel.fromMap(Map<String, dynamic> map) {
    return CardModel(
      id: map['id']?.toString() ?? '',
      titulo: map['titulo']?.toString() ?? '',
      categoria: map['categoria']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'categoria': categoria,
      'isVisible': isVisible,
      'isMatched': isMatched,
    };
  }

  CardModel copyWith({
    String? id,
    String? titulo,
    String? categoria,
    bool? isVisible,
    bool? isMatched,
  }) {
    return CardModel(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      categoria: categoria ?? this.categoria,
      isVisible: isVisible ?? this.isVisible,
      isMatched: isMatched ?? this.isMatched,
    );
  }

  @override
  String toString() {
    return 'CardModel(id: $id, titulo: $titulo, categoria: $categoria, isVisible: $isVisible, isMatched: $isMatched)';
  }
}