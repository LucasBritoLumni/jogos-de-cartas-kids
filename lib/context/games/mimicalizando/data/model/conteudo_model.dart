import 'dart:convert';

class ConteudoModel {
  final int id;
  final int pontos;
  final int categoriaId;

  final String titulo;
  final String imagem;
  final String categoria;
  final String dica;

  ConteudoModel({
    required this.id,
    required this.titulo,
    required this.imagem,
    required this.categoriaId,
      required this.categoria,
    required this.dica,
    required this.pontos,
  });

  ConteudoModel copyWith({
    int? id,
    String? titulo,
    String? imagem,
    int? categoriaId,
    String? categoria,
    String? dica,
    int? pontos,
  }) {
    return ConteudoModel(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      imagem: imagem ?? this.imagem,
      categoriaId: categoriaId ?? this.categoriaId,
      categoria: categoria ?? this.categoria,
      dica: dica ?? this.dica,
      pontos: pontos ?? this.pontos,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'titulo': titulo,
      'imagem': imagem,
      'categoriaId': categoriaId,
      'categoria': categoria,
      'dica': dica,
      'pontos': pontos,
    };
  }

  factory ConteudoModel.fromMap(Map<String, dynamic> map) {
    return ConteudoModel(
      id: map['id'] as int,
      titulo: map['titulo'] as String,  
      imagem: map['imagem'] as String,
      categoriaId: map['categoriaId'] as int,
      categoria: map['categoria'] as String,
      dica: map['dica'] as String,
      pontos: map['pontos'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory ConteudoModel.fromJson(String source) =>
      ConteudoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ConteudoModel(id: $id, titulo: $titulo,  imagem: $imagem, categoriaId: $categoriaId, categoria: $categoria, dica: $dica, pontos: $pontos)';
  }

  @override
  bool operator ==(covariant ConteudoModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.titulo == titulo &&
        other.imagem == imagem &&
        other.categoriaId == categoriaId &&
        other.categoria == categoria &&
        other.dica == dica &&
        other.pontos == pontos;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        titulo.hashCode ^
        imagem.hashCode ^
        categoriaId.hashCode ^
        categoria.hashCode ^
        dica.hashCode ^
        pontos.hashCode;
  }
}
