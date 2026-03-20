import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:brinca_junto/context/games/perguntas_biblicas/data/model/pergunta_model.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PerguntasBiblicasPartidaController extends GetxController {
  // Estado do jogo
  final RxBool isLoading = true.obs;
  final RxBool mostrandoResposta = false.obs;
  final RxInt perguntaAtualIndex = 0.obs;
  final RxInt alternativaSelecionada = (-1).obs;
  bool partidaEncerrada = false;
  
  // Configuração da partida
  final List<int> listIdsSelecteds = [];
  String nivel = 'medium';
  
  // Lista de jogadores
  List<PlayerModel> jogadores = [];
  
  // Jogador atual
  int jogadorAtualIndex = 0;
  PlayerModel get jogadorAtual => jogadores[jogadorAtualIndex];
  
  // Lista de perguntas para a partida
  List<PerguntaBiblicaModel> perguntas = [];
  PerguntaBiblicaModel? get perguntaAtual => 
      perguntas.isNotEmpty && perguntaAtualIndex.value < perguntas.length 
          ? perguntas[perguntaAtualIndex.value] 
          : null;
  
  // Cronômetro
  int tempoTotal = 30; // segundos
  final RxInt tempoRestante = 30.obs;
  Timer? _timer;
  
  // Pontuação
  final Map<int, int> pontuacaoJogadores = {};
  final RxInt pontuacaoRodada = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    _inicializarPartida();
  }
  
  @override
  void onClose() {
    _encerrarTimer();
    super.onClose();
  }
  
  void _inicializarPartida() async {
    isLoading.value = true;
    
    // Recuperar os argumentos passados para a tela
    final args = Get.arguments;
    if (args != null) {
      if (args['level'] != null) {
        nivel = args['level'];
      }
      
      if (args['listIdsSelecteds'] != null) {
        listIdsSelecteds.addAll(args['listIdsSelecteds']);
      }
      
      if (args['tempo'] != null) {
        tempoTotal = args['tempo'];
        tempoRestante.value = tempoTotal;
      }
    }
    
    // Carregar jogadores
    await _carregarJogadores();
    
    // Inicializar pontuações
    for (var jogador in jogadores) {
      pontuacaoJogadores[jogador.id] = 0;
    }
    
    // Carregar perguntas baseadas nas categorias e nível
    await _carregarPerguntas();
    
    isLoading.value = false;
    _iniciarRodada();
  }
  
  Future<void> _carregarJogadores() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> playersData = prefs.getStringList('playersData') ?? [];

      jogadores = playersData.map((data) {
        final parts = data.split('|');
        return PlayerModel(
          name: parts[0],
          color: Color(int.parse(parts[1])),
          id: int.parse(parts[2]),
          score: 0,
        );
      }).toList();
      
      // Se não tiver jogadores definidos, criar alguns para teste
      if (jogadores.isEmpty) {
        jogadores = [
          PlayerModel(id: 1, name: 'Jogador 1', score: 0, color: Colors.blue),
          PlayerModel(id: 2, name: 'Jogador 2', score: 0, color: Colors.red),
        ];
      }
    } catch (e) {
      // Criar jogadores padrão em caso de erro
      jogadores = [
        PlayerModel(id: 1, name: 'Jogador 1', score: 0, color: Colors.blue),
        PlayerModel(id: 2, name: 'Jogador 2', score: 0, color: Colors.red),
      ];
    }
  }
  
  Future<void> _carregarPerguntas() async {
    try {
      final String response = await rootBundle.loadString(
          'assets/json/games/perguntas-biblicas/perguntas-biblicas-conteudo.json');
      
      final body = jsonDecode(response);
      
      // Filtrar conteúdos por nível e categorias selecionadas
      perguntas = (body['data'] as List)
          .map((item) => PerguntaBiblicaModel.fromMap(item))
          .where((pergunta) => 
              listIdsSelecteds.contains(pergunta.categoriaId) && 
              _getNivelValue(pergunta.nivel) == _getNivelValue(nivel))
          .toList();
      
      // Embaralhar as perguntas
      perguntas.shuffle(Random());
      
      // Limitar quantidade de perguntas (opcional)
      if (perguntas.length > 15) {
        perguntas = perguntas.sublist(0, 15);
      }
    } catch (e) {
      // Em caso de erro, criar algumas perguntas de exemplo
      perguntas = [
        PerguntaBiblicaModel(
          id: 1,
          pergunta: 'Quem construiu a arca?',
          alternativas: ['Noé', 'Moisés', 'Abraão', 'Davi'],
          respostaCorreta: 0,
          pontos: 10,
          categoriaId: 1,
          categoria: 'Antigo Testamento',
          nivel: 'easy',
        ),
        PerguntaBiblicaModel(
          id: 2,
          pergunta: 'Quantos livros tem a Bíblia?',
          alternativas: ['39', '66', '73', '27'],
          respostaCorreta: 1,
          pontos: 10,
          categoriaId: 1,
          categoria: 'Geral',
          nivel: 'medium',
        ),
      ];
    }
  }
  
  void _iniciarRodada() {
    alternativaSelecionada.value = -1;
    mostrandoResposta.value = false;
    _iniciarTimer();
  }
  
  void _iniciarTimer() {
    _encerrarTimer();
    
    tempoRestante.value = tempoTotal;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (tempoRestante.value > 0) {
        tempoRestante.value--;
      } else {
        _timer?.cancel();
        _mostrarResposta();
      }
    });
  }
  
  void _encerrarTimer() {
    _timer?.cancel();
    _timer = null;
  }
  
  int _getNivelValue(String nivel) {
    switch (nivel.toLowerCase()) {
      case 'easy':
      case 'fácil':
        return 1;
      case 'medium':
      case 'médio':
        return 2;
      case 'hard':
      case 'difícil':
        return 3;
      default:
        return 2;
    }
  }
  
  void selecionarAlternativa(int index) {
    if (mostrandoResposta.value) return;
    
    alternativaSelecionada.value = index;
    _encerrarTimer();
    _mostrarResposta();
  }
  
  void _mostrarResposta() {
    mostrandoResposta.value = true;
    
    // Calcular pontuação da rodada
    if (perguntaAtual != null) {
      if (alternativaSelecionada.value == perguntaAtual!.respostaCorreta) {
        // Resposta correta - calcula pontos baseado no tempo restante
        pontuacaoRodada.value = perguntaAtual!.pontos + (tempoRestante.value * 2);
        
        // Atualizar pontuação do jogador
        pontuacaoJogadores[jogadorAtual.id] = 
            (pontuacaoJogadores[jogadorAtual.id] ?? 0) + pontuacaoRodada.value;
      } else {
        pontuacaoRodada.value = 0;
      }
    }
    
    // Aguardar um tempo antes de avançar para a próxima pergunta
    Future.delayed(const Duration(seconds: 3), () {
      proximaPergunta();
    });
  }
  
  void proximaPergunta() {
    if (perguntaAtualIndex.value < perguntas.length - 1) {
      // Avançar para próxima pergunta
      perguntaAtualIndex.value++;
      
      // Passar para o próximo jogador
      jogadorAtualIndex = (jogadorAtualIndex + 1) % jogadores.length;
      
      _iniciarRodada();
    } else {
      // Fim do jogo
      partidaEncerrada = true;
      update();
    }
  }
  
  bool isRespostaCorreta() {
    if (perguntaAtual == null) return false;
    return alternativaSelecionada.value == perguntaAtual!.respostaCorreta;
  }
  
  List<MapEntry<PlayerModel, int>> getJogadoresOrdenadosPorPontuacao() {
    List<MapEntry<PlayerModel, int>> result = [];
    
    for (var jogador in jogadores) {
      result.add(MapEntry(jogador, pontuacaoJogadores[jogador.id] ?? 0));
    }
    
    // Ordenar por pontuação (decrescente)
    result.sort((a, b) => b.value.compareTo(a.value));
    
    return result;
  }
  
  Color getCorAlternativa(int index) {
    if (!mostrandoResposta.value) {
      return alternativaSelecionada.value == index
          ? Colors.blue.withOpacity(0.3)
          : Colors.white;
    } else {
      if (index == perguntaAtual?.respostaCorreta) {
        return Colors.green.withOpacity(0.3);
      } else if (alternativaSelecionada.value == index) {
        return Colors.red.withOpacity(0.3);
      } else {
        return Colors.white;
      }
    }
  }
  
  void novoJogo() {
    perguntaAtualIndex.value = 0;
    jogadorAtualIndex = 0;
    
    // Resetar pontuações
    for (var jogador in jogadores) {
      pontuacaoJogadores[jogador.id] = 0;
    }
    
    // Embaralhar perguntas novamente
    perguntas.shuffle(Random());
    
    partidaEncerrada = false;
    _iniciarRodada();
  }
} 