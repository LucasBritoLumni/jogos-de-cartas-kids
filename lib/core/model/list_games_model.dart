// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ListGamesModel {
  int id;
  String nome;
  String descricao;
  int level;
  int qtdFree;
  int qtdVip;
  //categoriaCor
  ///STATUS É PARA SABER SE O JOGO ESTÁ DIPONÍVEL, TEM DESAFIO NOVO, EM BREVE, NOVAS CARTAS, LE
  String status;
  String? categoriaCor;
  String? categoriaIcone;
  String? route;
  String? idade;

  ///PREMIUM É UTILIZADO PARA SABER SE ESSA CATEGORIA PRECISA DE UM NÍVEL PREMIUM
  ///PARA ACESSAR, ASSIM PODEMOS LIBERAR O JOGO SEMPRE QUE QUISERMOS
  // bool premium;

  ListGamesModel({
    required this.id,
    required this.nome, 
    required this.descricao,
    required this.level,
    required this.qtdFree,
    required this.qtdVip,
    required this.status,
    this.categoriaCor,
    this.categoriaIcone,
    this.route,
    this.idade,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'level': level,
      'qtdFree': qtdFree,
      'qtdVip': qtdVip,
      'status': status,
      'categoriaCor': categoriaCor,
      'categoriaIcone': categoriaIcone,
      'route': route,
      'idade': idade,
      };
  }

  factory ListGamesModel.fromMap(Map<String, dynamic> map) {
    return ListGamesModel(
      id: map['id'] as int,
      nome: map['nome'] as String,
      descricao: map['descricao'] as String,
      level: map['level'] as int,
      qtdFree: map['qtdFree'] as int,
      qtdVip: map['qtdVip'] as int,
      status: map['status'] as String,
      categoriaCor: map['categoriaCor'] != null ? map['categoriaCor'] as String : null,
      categoriaIcone: map['categoriaIcone'] != null ? map['categoriaIcone'] as String : null,
      route: map['route'] != null ? map['route'] as String : null,
      idade: map['idade'] != null ? map['idade'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ListGamesModel.fromJson(String source) =>
      ListGamesModel.fromMap(json.decode(source) as Map<String, dynamic>);


}
