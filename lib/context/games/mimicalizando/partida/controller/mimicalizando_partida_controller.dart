import 'dart:async';
import 'dart:convert';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:brinca_junto/context/games/mimicalizando/data/model/conteudo_model.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';

class MimicalizandoPartidaController extends GetxController {
  bool isLoading = false;
  bool isRevealed = false;
  bool isPlaying = false;
  bool isFinished = false;
  bool isFinishedLoser = false;
  bool isFinishedWinner = false;
  bool gameEnded = false;

  void endGame() {
    print('🎮 Jogo finalizado');
    gameEnded = true;
    timer?.cancel();
    update();
  }

  int currentTime = 3;
  Timer? timer;

  List<int> listIdsSelecteds = [];
  List<ConteudoModel> listConteudos = [];
  List<PlayerModel> players = [];
  bool gameStarted = false;

  PlayerModel? playerWhoGuessed;

  @override
  void onInit() {
    print('🚀 Iniciando controller');
    listIdsSelecteds = Get.arguments['listIdsSelecteds'];
    loadPlayersFromMemory();
    getConteudos();
    super.onInit();
  }

  @override
  void onClose() {
    print('🔒 Fechando controller');
    timer?.cancel();
    super.onClose();
  }

  // ----------------------------
  // UI Helpers
  // ----------------------------

  Color getBackgroundColor() {
    if (isFinishedLoser) return AppThemes.errorRegular;
    if (isFinishedWinner) return Colors.green;
    if (isPlaying) return AppThemes.primaryRegular;
    return Colors.white;
  }

  // ----------------------------
  // Game Flow
  // ----------------------------

  void revealCard() {
    print('🃏 Revelando carta');
    isRevealed = true;
    update();
  }

  void setGameStarted() {
    print('▶️ Jogo iniciado');
    gameStarted = true;
    update();
  }

  void startGame() {
    print('🎲 Iniciando partida');
    isPlaying = true;
    isRevealed = true;
    currentTime = 3;
    startTimer();
    update();
  }

  void startTimer() {
    print('⏱️ Iniciando timer');
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (currentTime > 0) {
        currentTime--;
        print('⏰ Tempo restante: $currentTime');
        update();
      } else {
        timer.cancel();
        finishGameLoser();
      }
    });
  }

  Future<void> onPlayerScored(BuildContext context) async {
    print('🎯 Jogador pontuou');
    timer?.cancel();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final selectedPlayer = await showDialog<PlayerModel>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Quem acertou?'),
          content: SizedBox(
            height: 200,
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: players.length,
              itemBuilder: (_, index) {
                return ListTile(
                  title: AppText.title(
                    text: players[index].name,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  onTap: () => Navigator.pop(context, players[index]),
                );
              },
            ),
          ),
        ),
      );

      if (selectedPlayer != null) {
        print('✅ Jogador ${selectedPlayer.name} acertou');
        finishGameGoal(selectedPlayer);
      } else {
        print('🔄 Continuando timer após cancelamento');
        startTimer();
      }
    });
  }

  void finishGameGoal(PlayerModel acertador) async {
    print('🏆 Finalizando rodada com vitória');
    isPlaying = false;
    isFinishedWinner = true;
    playerWhoGuessed = acertador;
    givePointsTo(acertador);
    update();

    await Future.delayed(const Duration(seconds: 3), () {
      prepareNextRound();
    });
  }

  void finishGameLoser() async {
    if (isFinishedLoser) return;
    
    print('❌ Finalizando rodada com derrota');
    isPlaying = false;
    isFinishedLoser = true;
    removePointsFrom(players[0]);
    update();

    await Future.delayed(const Duration(seconds: 3));
    prepareNextRound();
  }

  void prepareNextRound() {
    if (gameEnded) return;
    
    print('🔄 Preparando próxima rodada');
    isFinished = false;
    isFinishedLoser = false;
    isFinishedWinner = false;
    isRevealed = false;
    currentTime = 60;
    playerWhoGuessed = null;

    if (listConteudos.isEmpty) {
      print('📭 Sem mais cartas disponíveis');
      endGame();
      return;
    }

    listConteudos.removeAt(0);

    if (listConteudos.isEmpty) {
      print('📭 Sem mais cartas disponíveis');
      endGame();
      return;
    }

    rotatePlayers();
    update();
  }

  void rotatePlayers() {
    print('🔄 Rotacionando jogadores');
    final first = players.removeAt(0);
    players.add(first);
  }

  // ----------------------------
  // Pontuação
  // ----------------------------

  void givePointsTo(PlayerModel acertador) {
    final pontos = listConteudos[0].pontos;
    print('➕ Adicionando $pontos pontos para ${players[0].name} e ${acertador.name}');
    players[0].score += pontos;
    acertador.score += pontos;
  }

  void removePointsFrom(PlayerModel player) {
    final pontos = listConteudos[0].pontos;
    print('➖ Removendo $pontos pontos de ${player.name}');
    player.score = (player.score - pontos).clamp(0, player.score);
  }

  // ----------------------------
  // Carregamento de dados
  // ----------------------------

  Future<void> getConteudos() async {
    print('📚 Carregando conteúdos');
    final String response = await rootBundle.loadString(
        'assets/json/games/mimicalizando/mimicalizando-conteudo.json');

    final body = jsonDecode(response);
    listConteudos = (body['data'] as List)
        .map((item) => ConteudoModel.fromMap(item))
        .where((conteudo) => listIdsSelecteds.contains(conteudo.categoriaId))
        .toList();

    print('📚 ${listConteudos.length} conteúdos carregados');
    isLoading = false;
    update();
  }

  void restartGame() {
    print('🔄 Reiniciando jogo');
    gameEnded = false;
    gameStarted = false;
    isFinished = false;
    isFinishedLoser = false;
    isFinishedWinner = false;
    isPlaying = false;
    isRevealed = false;
    currentTime = 60;
    playerWhoGuessed = null;
    listConteudos.clear();
    for (var p in players) {
      p.score = 0;
    }
    getConteudos();
    update();
  }

  Future<void> loadPlayersFromMemory() async {
    print('👥 Carregando jogadores da memória');
    isLoading = true;
    update();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> playersData = prefs.getStringList('playersData') ?? [];

    players = playersData.map((data) {
      final parts = data.split('|');
      return PlayerModel(
        name: parts[0],
        color: Color(int.parse(parts[1])),
        id: int.parse(parts[2]),
        score: 0,
      );
    }).toList();

    print('👥 ${players.length} jogadores carregados');
  }
}
