class BooksModel {
  final int id;
  final String nome;
  final String descricao;
  final String status;
  final String imagem;
  final String json;
  final String route;
  final String idade;
  final bool temAudio;

  BooksModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.status,
    required this.imagem,
    required this.json,
    required this.route,
    required this.idade,
    required this.temAudio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'status': status,
      'imagem': imagem,
      'json': json,
      'route': route,
      'idade': idade,
      'temAudio': temAudio,
    };
  }

  factory BooksModel.fromMap(Map<String, dynamic> map) {
    return BooksModel(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
      status: map['status'],
      imagem: map['imagem'],
      json: map['json'],
      route: map['route'],
      idade: map['idade'],
      temAudio: map['temAudio'],
    );
  }
}