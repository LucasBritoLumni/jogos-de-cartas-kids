import 'dart:convert';

class PerguntaQuizDoMilhaoModel {
  final int id;
  final String pergunta;
  final List<String> alternativas;
  final int respostaCorreta;
  final int pontos;
  final int categoriaId;
  final String categoria;
  final String nivel;
  final String? dica;
  final String? versiculo;
  
  PerguntaQuizDoMilhaoModel({
    required this.id,
    required this.pergunta,
    required this.alternativas,
    required this.respostaCorreta,
    required this.pontos,
    required this.categoriaId,
    required this.categoria,
    required this.nivel,
    this.dica,
    this.versiculo,
  });

  PerguntaQuizDoMilhaoModel copyWith({
    int? id,
    String? pergunta,
    List<String>? alternativas,
    int? respostaCorreta,
    int? pontos,
    int? categoriaId,
    String? categoria,
    String? nivel,
    String? dica,
    String? versiculo,
  }) {
    return PerguntaQuizDoMilhaoModel(
      id: id ?? this.id,
      pergunta: pergunta ?? this.pergunta,
      alternativas: alternativas ?? this.alternativas,
      respostaCorreta: respostaCorreta ?? this.respostaCorreta,
      pontos: pontos ?? this.pontos,
      categoriaId: categoriaId ?? this.categoriaId,
      categoria: categoria ?? this.categoria,
      nivel: nivel ?? this.nivel,
      dica: dica ?? this.dica,
      versiculo: versiculo ?? this.versiculo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'pergunta': pergunta,
      'alternativas': alternativas,
      'respostaCorreta': respostaCorreta,
      'pontos': pontos,
      'categoriaId': categoriaId,
      'categoria': categoria,
      'nivel': nivel,
      'dica': dica,
      'versiculo': versiculo,
    };
  }

  factory PerguntaQuizDoMilhaoModel.fromMap(Map<String, dynamic> map) {
    return PerguntaQuizDoMilhaoModel(
      id: map['id'] as int,
      pergunta: map['pergunta'] as String,
      alternativas: List<String>.from(map['alternativas']),
      respostaCorreta: map['respostaCorreta'] as int,
      pontos: map['pontos'] as int,
      categoriaId: map['categoriaId'] as int,
      categoria: map['categoria'] as String,
      nivel: map['nivel'] as String,
      dica: map['dica'] != null ? map['dica'] as String : null,
      versiculo: map['versiculo'] != null ? map['versiculo'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PerguntaQuizDoMilhaoModel.fromJson(String source) =>
      PerguntaQuizDoMilhaoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PerguntaBiblicaModel(id: $id, pergunta: $pergunta, alternativas: $alternativas, respostaCorreta: $respostaCorreta, pontos: $pontos, categoriaId: $categoriaId, categoria: $categoria, nivel: $nivel, dica: $dica, versiculo: $versiculo)';
  }
} 