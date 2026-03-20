// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class BookSimpleModel {
  final int id;
  final String nome;
  final String descricao;
  final String status;
  final String imagem;
  final String audio;
  final List<PaginaModel> paginas;

  BookSimpleModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.status,
    required this.imagem,
    required this.audio,
    required this.paginas,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'status': status,
      'imagem': imagem,
      'audio': audio,
      'paginas': paginas.map((x) => x.toMap()).toList(),
    };
  }

  factory BookSimpleModel.fromMap(Map<String, dynamic> map) {
    return BookSimpleModel(
      id: map['id'] ?? 0,
      nome: map['nome'] as String,
      descricao: map['descricao'] as String,
      status: map['status'] as String,
      imagem: map['imagem'] as String,
      audio: map['audio'] as String,
      paginas: List<PaginaModel>.from(
        (map['paginas'] as List<dynamic>).map<PaginaModel>(
          (x) => PaginaModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory BookSimpleModel.fromJson(String source) =>
      BookSimpleModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class PaginaModel {
  final int id;
  final String imagem;
  final String audio;
  final String texto;

  PaginaModel({
    required this.id,
    required this.imagem,
    required this.audio,
    required this.texto,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'imagem': imagem,
      'audio': audio,
      'texto': texto,
    };
  }

  factory PaginaModel.fromMap(Map<String, dynamic> map) {
    return PaginaModel(
      id: map['id'] ?? 0,
      imagem: map['imagem'] as String,
      audio: map['audio'] as String,
      texto: map['texto'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory PaginaModel.fromJson(String source) =>
      PaginaModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
