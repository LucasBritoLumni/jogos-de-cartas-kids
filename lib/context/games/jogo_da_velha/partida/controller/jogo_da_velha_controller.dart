import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../data/jogo_da_velha_model.dart';

/// Controlador responsável por gerenciar a lógica do jogo da velha
/// Utiliza o padrão GetX para gerenciamento de estado
class JogoDaVelhaController extends GetxController {
  /// Lista reativa de jogadores participantes
  final RxList<Jogador> jogadores = <Jogador>[].obs;

  /// Controla a visibilidade do ranking
  final RxBool mostrarRanking = false.obs;

  /// Indica se o jogo está carregando dados
  final RxBool isLoading = true.obs;

  /// Modelo do jogo atual
  late JogoDaVelhaModel jogo;

  /// Jogador que está fazendo a jogada atual
  Jogador? jogadorAtual;

  /// Controla a visibilidade do feedback de vitória
  final RxBool mostrarFeedbackVitoria = false.obs;

  /// Cor de fundo reativa
  final Rx<Color> corFundo = Colors.white.obs;

  // Cores para os símbolos
  static const Color corXis = Colors.blue;
  static const Color corCirculo = Colors.red;

  @override
  void onInit() {
    print('Iniciando JogoDaVelhaController');
    super.onInit();
    loadPlayersFromMemory();
  }

  /// Carrega os jogadores salvos na memória do dispositivo
  /// Se não houver jogadores salvos, cria dois jogadores padrão
  Future<void> loadPlayersFromMemory() async {
    print('Carregando jogadores da memória');
    isLoading.value = true;
    update();

    final prefs = await SharedPreferences.getInstance();
    final playersData = prefs.getStringList('playersData') ?? [];
    print('Dados dos jogadores encontrados: ${playersData.length}');

    jogadores.value = playersData.asMap().entries.map((entry) {
      final index = entry.key;
      final parts = entry.value.split('|');
      print('Criando jogador: ${parts[0]}');
      return Jogador(
        nome: parts[0],
        simbolo: SimboloJogador.vazio,
      );
    }).toList();

    if (jogadores.isEmpty) {
      print('Nenhum jogador encontrado, criando jogadores padrão');
      jogadores.value = [
        Jogador(nome: 'Jogador 1', simbolo: SimboloJogador.vazio),
        Jogador(nome: 'Jogador 2', simbolo: SimboloJogador.vazio),
      ];
    }

    await _iniciarRodada(jogadores[0], jogadores[1]);
    isLoading.value = false;
    update();
    print('Carregamento de jogadores concluído');
  }

  /// Inicia uma nova rodada com dois jogadores
  /// Define os símbolos X e O para os jogadores
  Future<void> _iniciarRodada(Jogador j1, Jogador j2) async {
    print('Iniciando nova rodada');
    print('Jogador 1: ${j1.nome} (X)');
    print('Jogador 2: ${j2.nome} (O)');
    
    j1.simbolo = SimboloJogador.xis;
    j2.simbolo = SimboloJogador.circulo;

    jogo = JogoDaVelhaModel(
      jogadores: jogadores,
      jogador1: j1,
      jogador2: j2,
    );
    
    // Define o jogador atual como o primeiro jogador (X)
    jogadorAtual = j1;
    
    print('Rodada iniciada com sucesso');
  }

  /// Registra uma jogada no tabuleiro
  void fazerJogada(int linha, int coluna, Jogador jogador) {
    print('Jogada realizada: ${jogador.nome} na posição [$linha,$coluna]');
    
    // Verifica se é a vez do jogador
    if (jogadorAtual != null && jogadorAtual != jogador) {
      print('Não é a vez do jogador ${jogador.nome}');
      return;
    }
    
    jogo.fazerJogada(linha, coluna, jogador);
    
    // Atualiza o jogador atual após a jogada
    jogadorAtual = jogador == jogador1 ? jogador2 : jogador1;
    
    if (jogo.jogoTerminado) {
      print('Jogo terminado!');
      _mostrarFeedbackVitoria();
    }
    update();
  }

  /// Prepara a próxima rodada do jogo
  void prepararProximaRodada() {
    print('Preparando próxima rodada');
    final vencedor = jogo.vencedor;
    if (vencedor != null) {
      print('Vencedor da rodada: ${vencedor.nome}');
      final proximo = _buscarProximoJogadorExceto(vencedor);
      if (proximo == null) {
        print('Não há mais jogadores disponíveis');
        mostrarRanking.value = true;
        mostrarFeedbackVitoria.value = false;
        update();
        return;
      }
      print('Próximo adversário: ${proximo.nome}');
      _iniciarRodada(vencedor, proximo);
    } else {
      print('Empate! Repetindo mesma dupla');
      _iniciarRodada(jogo.jogador1, jogo.jogador2);
    }

    if (jogadores.every((j) => j.jaJogou)) {
      print('Todos os jogadores já participaram');
      mostrarRanking.value = true;
    }

    jogo.reiniciarTabuleiro();
    update();
    print('Próxima rodada preparada');
  }

  /// Busca o próximo jogador disponível
  Jogador? _buscarProximoJogadorExceto(Jogador atual) {
    print('Buscando próximo jogador (exceto ${atual.nome})');
    final candidatos = jogadores.where((j) => j.nome != atual.nome && !j.jaJogou).toList();
    final proximo = candidatos.isNotEmpty ? candidatos.first : null;
    print('Próximo jogador encontrado: ${proximo?.nome ?? "nenhum"}');
    return proximo;
  }

  /// Reinicia o jogo
  void reiniciarJogo() {
    print('Reiniciando jogo');
    jogo.reiniciarJogo();
    mostrarRanking.value = false;
    jogadorAtual = null; // Reseta o jogador atual
    _iniciarRodada(jogadores[0], jogadores[1]);
    update();
    print('Jogo reiniciado');
  }

  /// Zera a pontuação
  void zerarPontuacao() {
    print('Zerando pontuação de todos os jogadores');
    jogo.zerarPontuacao();
    update();
    print('Pontuação zerada');
  }

  /// Alterna a visibilidade do ranking
  void toggleRanking() {
    print('Alternando visibilidade do ranking');
    mostrarRanking.value = !mostrarRanking.value;
    print('Ranking ${mostrarRanking.value ? "visível" : "oculto"}');
  }

  /// Retorna a lista de jogadores ordenada por número de vitórias
  List<Jogador> get rankingJogadores {
    print('Obtendo ranking de jogadores');
    final sorted = List<Jogador>.from(jogadores);
    sorted.sort((a, b) => b.vitorias.compareTo(a.vitorias));
    print('Ranking gerado com ${sorted.length} jogadores');
    return sorted;
  }

  /// Retorna o jogador 1 da rodada atual
  Jogador get jogador1 => jogo.jogador1;

  /// Retorna o jogador 2 da rodada atual
  Jogador get jogador2 => jogo.jogador2;

  /// Retorna true se todos os jogadores já participaram
  bool get todosJogaram => jogo.todosJogaram;

  void _mostrarFeedbackVitoria() {
    print('Mostrando feedback de vitória');
    mostrarFeedbackVitoria.value = true;
    corFundo.value = Colors.green;

    Future.delayed(const Duration(seconds: 3), () {
      print('Ocultando feedback de vitória');
      mostrarFeedbackVitoria.value = false;
      corFundo.value = Colors.white;
      prepararProximaRodada();
    });
  }

  Color getCorSimbolo(SimboloJogador simbolo) {
    return simbolo == SimboloJogador.xis ? corXis : corCirculo;
  }

  bool isJogadorAtual(Jogador jogador) {
    return jogadorAtual?.nome == jogador.nome;
  }
}
