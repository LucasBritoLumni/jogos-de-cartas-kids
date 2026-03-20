import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/partida/data/model/card_model.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Controller responsável por gerenciar a lógica do jogo da memória
class JogoDaMemoriaPartidaController extends GetxController {
  /// Lista de cartas do jogo
  List<CardModel> baralho = [];
  
  /// Lista de jogadores participantes
  List<PlayerModel> players = [];
  
  /// Jogador que está com a vez atual
  late PlayerModel jogadorAtual;

  /// Contador de cartas viradas na rodada atual
  int cartasViradas = 0;
  
  /// Índice da primeira carta virada
  int? primeiraCartaIndex;
  
  /// Índice da segunda carta virada
  int? segundaCartaIndex;

  /// Lista observável de cartas que tiveram erro no par
  final RxList<int> cartasComErro = <int>[].obs;
  
  /// Conjunto observável de cartas que formaram pares corretos
  final RxSet<int> cartasComAcerto = <int>{}.obs;

  /// Flag indicando se o jogo foi finalizado
  bool jogoFinalizado = false;
  
  /// Flag indicando se é possível virar uma carta
  bool podeVirarCarta = true;

  /// Nível de dificuldade do jogo ('easy', 'medium' ou 'hard')
  String level = 'medium';
  
  /// Flag observável indicando se o jogo está carregando
  final RxBool isLoading = true.obs;
  
  /// Timer para controlar o tempo de cada jogador
  Timer? _timer;
  
  /// Tempo restante para o jogador atual
  final RxInt tempoRestante = 0.obs;
  
  /// Flag indicando se o timer está ativo
  final RxBool timerAtivo = false.obs;
  
  /// Retorna o tempo inicial baseado no nível de dificuldade
  int _getTempoInicial() {
    switch (level) {
      case 'easy':
         print('⏱️ Obtendo tempo inicial para nível: $level');
        return 30; // 30 segundos para nível fácil
      case 'medium':
         print('⏱️ Obtendo tempo inicial para nível: $level');
        return 20; // 20 segundos para nível médio
      case 'hard':
         print('⏱️ Obtendo tempo inicial para nível: $level');
        return 15; // 15 segundos para nível difícil
      default:
         print('⏱️ Obtendo tempo inicial para nível: $level');
        return 20;
    }
  }

  @override
  void onInit() {
    print('🚀 Inicializando JogoDaMemoriaPartidaController');
    super.onInit();
    
    if (Get.arguments != null) {
      print('📝 Argumentos recebidos: ${Get.arguments}');
      if (Get.arguments['level'] != null) {
        level = Get.arguments['level'];
        print('🎮 Nível definido: $level');
      }
    }
    
    _initGame();
  }
  
  @override
  void onClose() {
    print('🔒 Fechando controller');
    _cancelarTimer();
    super.onClose();
  }

  /// Inicializa o jogo carregando jogadores e cartas
  Future<void> _initGame() async {
    print('🎲 Iniciando jogo');
    isLoading.value = true;
    update();
    
    try {
      await loadPlayersFromMemory();
      if (players.isNotEmpty) {
        try {
          await carregarCartas();
          iniciarPartida();
        } catch (e) {
          print('❌ Erro ao carregar cartas: $e');
          _criarBaralhoMinimo();
          iniciarPartida();
        }
      }
    } catch (e) {
      print('❌ Erro ao inicializar o jogo: $e');
      Get.snackbar(
        'Erro',
        'Não foi possível inicializar o jogo',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
      update();
    }
  }

  /// Carrega os jogadores salvos na memória do dispositivo
  Future<void> loadPlayersFromMemory() async {
    print('👥 Carregando jogadores da memória');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> playersData = prefs.getStringList('playersData') ?? [];

      if (playersData.isEmpty) {
        print('⚠️ Nenhum jogador encontrado na memória');
        Get.snackbar(
          'Atenção',
          'Nenhum jogador encontrado. Adicione jogadores primeiro.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      players = playersData.map((data) {
        final parts = data.split('|');
        return PlayerModel(
          name: parts[0],
          color: Color(int.parse(parts[1])),
          id: int.parse(parts[2]),
          score: 0,
        );
      }).toList();

      jogadorAtual = players.first;
      print('✅ ${players.length} jogadores carregados com sucesso');
    } catch (e) {
      print('❌ Erro ao carregar jogadores: $e');
      rethrow;
    }
  }

  /// Carrega as cartas do jogo a partir do arquivo JSON
  Future<void> carregarCartas() async {
    print('🃏 Iniciando carregamento de cartas');
    try {
      final String response = await rootBundle.loadString(
          'assets/json/games/mimicalizando/mimicalizando-conteudo.json');
      final body = jsonDecode(response);

      print('📦 Carregando cartas do JSON: ${body['data'].length} itens encontrados');
      
      List<CardModel> todas = [];
      
      try {
        todas = (body['data'] as List).map((e) {
          try {
            return CardModel.fromMap(e);
          } catch (err) {
            print('❌ Erro ao converter item: $e');
            print('❌ Detalhe do erro: $err');
            return CardModel(
              id: 'erro',
              titulo: 'Erro',
              categoria: 'Erro',
            );
          }
        }).toList();
      } catch (mapError) {
        print('❌ Erro ao mapear lista: $mapError');
        rethrow;
      }

      print('✅ Total de cartas carregadas: ${todas.length}');
      
      final embaralhado = List<CardModel>.from(todas)..shuffle();

      int totalPares = level == 'easy'
          ? 4
          : level == 'medium'
              ? 6
              : 8;
              
      print('🎯 Selecionando $totalPares pares para o nível $level');
              
      final selecionadas = embaralhado.take(totalPares).toList();
      final duplicadas = [...selecionadas, ...selecionadas];

      baralho = List<CardModel>.from(duplicadas.map((e) => e.copyWith()))
        ..shuffle();
        
      print('✅ Baralho criado com ${baralho.length} cartas');
    } catch (e) {
      print('❌ Erro ao carregar cartas: $e');
      rethrow;
    }
  }
  
  /// Inicia o timer para o jogador atual
  void _iniciarTimer() {
    print('⏱️ Iniciando timer');
    _cancelarTimer();
    
    tempoRestante.value = _getTempoInicial();
    timerAtivo.value = true;
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (tempoRestante.value > 0) {
        tempoRestante.value--;
        
        // Alertar quando estiver acabando o tempo (menos de 5 segundos)
        if (tempoRestante.value <= 5 && tempoRestante.value > 0) {
          print('⚠️ Tempo acabando: ${tempoRestante.value} segundos');
          // Opcional: Reproduzir som de alerta aqui
        }
      } else {
        _tempoEsgotado();
      }
    });
    print('⏱️ Timer iniciado com ${tempoRestante.value} segundos');
  }
  
  /// Cancela o timer atual
  void _cancelarTimer() {
    print('⏱️ Cancelando timer');
    _timer?.cancel();
    _timer = null;
    timerAtivo.value = false;
  }
  
  /// Gerencia o comportamento quando o tempo do jogador acaba
  void _tempoEsgotado() {
    print('⏰ Tempo esgotado');
    if (!jogoFinalizado) {
      print('⏰ Tempo esgotado para o jogador ${jogadorAtual.name}');
      
      // Guarda referência do jogador atual antes de mudar
      final jogadorAnterior = jogadorAtual;
      
      if (cartasViradas == 1 && primeiraCartaIndex != null) {
        print('🔄 Virando carta de volta');
        baralho[primeiraCartaIndex!].isVisible = false;
        cartasViradas = 0;
        primeiraCartaIndex = null;
      }
      
      _proximoJogador();
      
      // Atualiza a UI para mostrar o próximo jogador antes de mostrar o snackbar
      update();
      
      Get.snackbar(
        'Tempo Esgotado! ⏱️',
        'O tempo de ${jogadorAnterior.name} acabou!\nAgora é a vez de ${jogadorAtual.name}',
        backgroundColor: Colors.deepOrange,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(10),
        borderRadius: 10,
        icon: const Icon(
          Icons.timer_off,
          color: Colors.white,
        ),
        shouldIconPulse: true,
      );
    }
    
    // Agora inicia o timer para o próximo jogador
    _iniciarTimer();
  }

  void iniciarPartida() {
    print('🎮 Iniciando nova partida');
    jogoFinalizado = false;
    cartasComErro.clear();
    cartasComAcerto.clear();
    primeiraCartaIndex = null;
    segundaCartaIndex = null;
    cartasViradas = 0;
    podeVirarCarta = true;
    
    for (var p in players) {
      p.score = 0;
    }
    print('📊 Pontuações zeradas');
    
    carregarCartas();
    jogadorAtual = players.first;
    print('👤 Primeiro jogador: ${jogadorAtual.name}');
    
    _iniciarTimer();
    
    update();
  }

  void reiniciarPontuacoes() {
    print('🔄 Reiniciando pontuações');
    for (var p in players) {
      p.score = 0;
    }
    update();
  }

  void virarCarta(int index) {
    print('🃏 Tentando virar carta no índice $index');
    if (!podeVirarCarta || 
        baralho[index].isVisible || 
        baralho[index].isMatched) {
      print('❌ Não é possível virar a carta');
      return;
    }

    baralho[index].isVisible = true;
    cartasViradas++;
    print('🃏 Carta virada. Total de cartas viradas: $cartasViradas');

    if (cartasViradas == 1) {
      primeiraCartaIndex = index;
      print('🃏 Primeira carta virada no índice $index');
    } else if (cartasViradas == 2) {
      segundaCartaIndex = index;
      print('🃏 Segunda carta virada no índice $index');
      podeVirarCarta = false;
      _cancelarTimer();
      
      _verificarPar();
    }

    update();
  }

  Future<void> _verificarPar() async {
    if (primeiraCartaIndex == null || segundaCartaIndex == null) return;

    final carta1 = baralho[primeiraCartaIndex!];
    final carta2 = baralho[segundaCartaIndex!];

    if (carta1.titulo == carta2.titulo) {
      // Acertou o par
      carta1.isMatched = true;
      carta2.isMatched = true;
      cartasComAcerto.addAll([primeiraCartaIndex!, segundaCartaIndex!]);
      jogadorAtual.score++;
      
      // Pequeno delay para visualizar o acerto
      await Future.delayed(const Duration(milliseconds: 500));
      cartasComAcerto.clear();
      
      // O jogador continua jogando após acertar
      // Reinicia o timer com tempo bônus se acertar
      tempoRestante.value = _getTempoInicial() + 5; // Tempo extra como bônus
    } else {
      // Errou o par - mostra o efeito de tremida
      cartasComErro.addAll([primeiraCartaIndex!, segundaCartaIndex!]);
      update();
      
      // Aguarda um tempo para mostrar o erro
      await Future.delayed(const Duration(seconds: 1));
      
      // Vira as cartas para baixo novamente
      carta1.isVisible = false;
      carta2.isVisible = false;
      cartasComErro.clear();
      
      // Passa a vez para o próximo jogador
      _proximoJogador();
    }

    primeiraCartaIndex = null;
    segundaCartaIndex = null;
    cartasViradas = 0;
    
    // Verifica se o jogo terminou
    if (baralho.every((c) => c.isMatched)) {
      jogoFinalizado = true;
      _cancelarTimer();
    } else {
      // Reinicia o timer apenas se o jogo não tiver acabado
      _iniciarTimer();
    }
    
    // Permite virar novas cartas
    podeVirarCarta = true;
    update();
  }

  void _proximoJogador() {
    // Encontra o índice do jogador atual
    int indexAtual = players.indexWhere((p) => p.name == jogadorAtual.name);
    
    // Passa para o próximo jogador (ou volta para o primeiro)
    int proximoIndex = (indexAtual + 1) % players.length;
    jogadorAtual = players[proximoIndex];
    print('👤 Vez do jogador: ${jogadorAtual.name}');
  }
  
  void finalizarPartida() {
    // Confirma se o usuário quer sair
    Get.defaultDialog(
      title: 'Finalizar jogo?',
      content: const Text('Tem certeza que deseja encerrar a partida?'),
      textConfirm: 'Sim',
      textCancel: 'Não',
      confirmTextColor: Colors.white,
      onConfirm: () {
        _cancelarTimer();
        Get.back(); // Fecha o diálogo
        Get.back(); // Volta para a tela anterior
      },
    );
  }
  
  // Cria um baralho mínimo com alguns pares em caso de falha no carregamento
  void _criarBaralhoMinimo() {
    print('⚠️ Criando baralho mínimo de emergência');
    baralho = [];
    
    // Define tamanho baseado no nível
    int totalPares = level == 'easy'
        ? 4
        : level == 'medium'
            ? 6
            : 8;
            
    // Cria cartas básicas com emojis
    List<String> emojis = ['😀', '😎', '🚀', '🎮', '🎯', '🎲', '🎸', '🎭', '⚽', '🏆', '🌈', '🦄'];
    emojis.shuffle();
    
    List<CardModel> selecionados = emojis.take(totalPares).map((emoji) => 
      CardModel(
        id: emoji,
        titulo: emoji,
        categoria: 'emoji',
      )).toList();
      
    // Duplica para formar pares
    baralho = [...selecionados, ...selecionados.map((c) => c.copyWith())];
    baralho.shuffle();
    
    print('🃏 Baralho mínimo criado com ${baralho.length} cartas');
  }

  List<PlayerModel> calcularRanking() {
    List<PlayerModel> ranking = List.from(players);
    ranking.sort((a, b) => b.score.compareTo(a.score)); // Ordena por score (decrescente)
    return ranking;
  }
}
