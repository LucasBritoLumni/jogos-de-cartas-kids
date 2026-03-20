import 'dart:convert';

class CategoriasQuizDoMilhaoModel {
  int id;
  String nome;
  String icone;
  String cor;
  bool isPremium;
  int quantidade;
  String descricao;

  CategoriasQuizDoMilhaoModel({
    required this.id,
    required this.nome,
    required this.icone,
    required this.cor,
    required this.isPremium,
    required this.quantidade,
    required this.descricao,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'icone': icone,
      'cor': cor,
      'isPremium': isPremium,
      'quantidade': quantidade,
      'descricao': descricao,
    };
  }

  factory CategoriasQuizDoMilhaoModel.fromMap(Map<String, dynamic> map) {
    return CategoriasQuizDoMilhaoModel(
      id: map['id'] as int,
      nome: map['nome'] as String,
      icone: map['icone'] as String,
      cor: map['cor'] as String,
      isPremium: map['isPremium'] as bool,
      quantidade: map['quantidade'] as int,
      descricao: map['descricao'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriasQuizDoMilhaoModel.fromJson(String source) =>
      CategoriasQuizDoMilhaoModel.fromMap(
          json.decode(source) as Map<String, dynamic>);
} 