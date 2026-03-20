import 'dart:async';
import 'dart:math';

import 'package:brinca_junto/context/games/quem_sou_eu/data/model/categoria_model.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Modelo de conteúdo para o jogo "Quem Sou Eu"
class ConteudoQuemSouEu {
  final String texto;
  final String? imagemUrl;
  final int pontos;
  
  ConteudoQuemSouEu({
    required this.texto, 
    this.imagemUrl,
    this.pontos = 1,
  });
}

/// Controller responsável por gerenciar a lógica do jogo "Quem Sou Eu"
class QuemSouEuPartidaController extends GetxController {
  // Estado do jogo
  final RxBool isLoading = true.obs;
  bool partidaEncerrada = false;
  bool prontoPraComecar = false;
  
  // Controle de estado da tela
  bool mostrandoPreparacao = true;
  
  // Lista de jogadores
  List<PlayerModel> jogadores = [];
  
  // Jogador atual
  int jogadorAtualIndex = 0;
  PlayerModel get jogadorAtual => jogadores[jogadorAtualIndex];
  
  // Lista de conteúdos para a partida
  List<ConteudoQuemSouEu> conteudos = [];
  int conteudoAtualIndex = 0;
  ConteudoQuemSouEu? get conteudoAtual => 
      conteudos.isNotEmpty && conteudoAtualIndex < conteudos.length 
      ? conteudos[conteudoAtualIndex] 
      : null;
  
  // Cronômetro
  int tempoTotal = 60; // segundos
  final RxInt tempoRestante = 60.obs;
  Timer? _timer;
  
  // Configuração da partida
  CategoriasQuemSouEuModel? categoriaEscolhida;
  final List<int> listIdsSelecteds = [];
  
  @override
  void onInit() {
    print('🚀 Iniciando QuemSouEuPartidaController');
    super.onInit();
    _inicializarPartida();
  }
  
  @override
  void onClose() {
    print('🔒 Fechando controller');
    _encerrarTimer();
    super.onClose();
  }
  
  /// Inicializa a partida com as configurações recebidas
  void _inicializarPartida() async {
    print('🎲 Inicializando partida');
    isLoading.value = true;
    update();
    
    // Recuperar os argumentos passados para a tela
    final args = Get.arguments;
    if (args != null) {
      print('📝 Argumentos recebidos: $args');
      
      if (args['categoria'] != null) {
        categoriaEscolhida = args['categoria'];
        print('🎯 Categoria escolhida: ${categoriaEscolhida?.nome}');
      }
      
      if (args['listIdsSelecteds'] != null) {
        listIdsSelecteds.addAll(args['listIdsSelecteds']);
        print('🎯 IDs selecionados: $listIdsSelecteds');
      }
      
      if (args['tempo'] != null) {
        tempoTotal = args['tempo'];
        tempoRestante.value = tempoTotal;
        print('⏱️ Tempo definido: $tempoTotal segundos');
      }
    }
    
    // Carregar jogadores
    await _carregarJogadores();
    
    // Carregar conteúdos baseados nas categorias
    await _carregarConteudos();
    
    isLoading.value = false;
    mostrandoPreparacao = true;
    update();
  }
  
  /// Carrega os jogadores salvos na memória
  Future<void> _carregarJogadores() async {
    print('👥 Carregando jogadores da memória');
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

      print('👥 ${jogadores.length} jogadores carregados');
      
      // Se não tiver jogadores definidos, criar alguns para teste
      if (jogadores.isEmpty) {
        print('⚠️ Nenhum jogador encontrado, criando jogadores padrão');
        jogadores = [
          PlayerModel(id: 1, name: 'Jogador 1', score: 0, color: Colors.blue),
          PlayerModel(id: 2, name: 'Jogador 2', score: 0, color: Colors.red),
        ];
      }
    } catch (e) {
      print('❌ Erro ao carregar jogadores: $e');
      // Criar jogadores padrão em caso de erro
      jogadores = [
        PlayerModel(id: 1, name: 'Jogador 1', score: 0, color: Colors.blue),
        PlayerModel(id: 2, name: 'Jogador 2', score: 0, color: Colors.red),
      ];
    }
  }
  
  /// Carrega os conteúdos para o jogo
  Future<void> _carregarConteudos() async {
    print('📚 Carregando conteúdos');
    try {
      // Na versão final, carregue de um arquivo JSON
      // final String response = await rootBundle.loadString(
      //     'assets/json/games/quem-sou-eu/quem-sou-eu-conteudo.json');
      // final body = jsonDecode(response);
      // conteudos = (body['data'] as List)
      //     .map((item) => ConteudoQuemSouEu.fromMap(item))
      //     .where((conteudo) => listIdsSelecteds.contains(conteudo.categoriaId))
      //     .toList();
      
      // Para demonstração, criamos conteúdos fictícios
      conteudos = [
        ConteudoQuemSouEu(texto: 'Leão', pontos: 1),
        ConteudoQuemSouEu(texto: 'Elefante', pontos: 1),
        ConteudoQuemSouEu(texto: 'Girafa', pontos: 1),
        ConteudoQuemSouEu(texto: 'Cachorro', pontos: 1),
        ConteudoQuemSouEu(texto: 'Gato', pontos: 1),
        ConteudoQuemSouEu(texto: 'Macaco', pontos: 1),
        ConteudoQuemSouEu(texto: 'Tigre', pontos: 1),
        ConteudoQuemSouEu(texto: 'Urso', pontos: 1),
        ConteudoQuemSouEu(texto: 'Lobo', pontos: 1),
        ConteudoQuemSouEu(texto: 'Raposa', pontos: 1),
      ];
      
      // Embaralhar os conteúdos para tornar o jogo mais interessante
      conteudos.shuffle(Random());
      print('📚 ${conteudos.length} conteúdos carregados');
    } catch (e) {
      print('❌ Erro ao carregar conteúdos: $e');
      conteudos = [
        ConteudoQuemSouEu(texto: 'Leão', pontos: 1),
        ConteudoQuemSouEu(texto: 'Gato', pontos: 1),
        ConteudoQuemSouEu(texto: 'Cachorro', pontos: 1),
      ];
    }
  }
  
  // --------------------------------
  // Controle de fluxo do jogo
  // --------------------------------
  
  /// Indica que o jogador já colocou o celular na testa e está pronto para começar
  void confirmarPronto() {
    print('👍 Jogador confirmou que está pronto');
    mostrandoPreparacao = false;
    _iniciarRodada();
    update();
  }
  
  /// Inicia a rodada para o jogador atual
  void _iniciarRodada() {
    print('🎮 Iniciando rodada para: ${jogadorAtual.name}');
    // Reiniciar contadores para a nova rodada
    conteudoAtualIndex = 0;
    tempoRestante.value = tempoTotal;
    _iniciarTimer();
    update();
  }
  
  /// Inicia o timer para a rodada atual
  void _iniciarTimer() {
    print('⏱️ Iniciando timer de ${tempoRestante.value} segundos');
    _encerrarTimer();
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (tempoRestante.value > 0) {
        tempoRestante.value--;
        update();
      } else {
        // Tempo acabou
        print('⏱️ Tempo esgotado!');
        _finalizarRodada();
      }
    });
  }
  
  /// Encerra o timer atual
  void _encerrarTimer() {
    _timer?.cancel();
    _timer = null;
  }
  
  /// Marca a palavra atual como acertada
  void acertarPalavra() {
    if (partidaEncerrada) return;
    
    print('✅ Palavra acertada: ${conteudoAtual?.texto}');
    // Adicionar pontos ao jogador atual
    jogadorAtual.score += conteudoAtual?.pontos ?? 1;
    
    // Passar para o próximo jogador, uma palavra por jogador
    _finalizarRodada();
  }
  
  /// Pula a palavra atual sem pontuar
  void pularPalavra() {
    if (partidaEncerrada) return;
    
    print('⏭️ Palavra pulada: ${conteudoAtual?.texto}');
    // Não adiciona pontos e passa para o próximo jogador
    _finalizarRodada();
  }
  
  /// Avança para o próximo conteúdo
  void _proximoConteudo() {
    conteudoAtualIndex++;
    
    // Verificar se acabaram os conteúdos
    if (conteudoAtualIndex >= conteudos.length) {
      print('📚 Todos os conteúdos foram mostrados');
      // Reiniciar os conteúdos se acabaram
      conteudos.shuffle(Random());
      conteudoAtualIndex = 0;
    }
    
    update();
  }
  
  /// Finaliza a rodada atual
  void _finalizarRodada() {
    print('🏁 Finalizando rodada para: ${jogadorAtual.name}');
    // Parar o timer
    _encerrarTimer();
    
    // Avançar para o próximo conteúdo antes de passar para o próximo jogador
    _proximoConteudo();
    
    // Avançar para o próximo jogador
    _proximoJogador();
  }
  
  /// Avança para o próximo jogador
  void _proximoJogador() {
    jogadorAtualIndex++;
    
    // Verificar se todos os jogadores já jogaram
    if (jogadorAtualIndex >= jogadores.length) {
      print('👥 Todos os jogadores já jogaram');
      _encerrarPartida();
    } else {
      print('👤 Próximo jogador: ${jogadores[jogadorAtualIndex].name}');
      // Embaralhar os conteúdos novamente para o próximo jogador
      conteudos.shuffle(Random());
      mostrandoPreparacao = true;
      update();
    }
  }
  
  /// Encerra a partida e exibe o ranking final
  void _encerrarPartida() {
    print('🏆 Encerrando partida e mostrando ranking');
    partidaEncerrada = true;
    _encerrarTimer();
    update();
  }
  
  /// Encerra a partida manualmente
  void encerrarPartidaManualmente() {
    print('⛔ Partida encerrada manualmente');
    _encerrarPartida();
  }
  
  /// Inicia uma nova rodada
  void iniciarNovaRodada() {
    print('🔄 Iniciando nova rodada');
    // Manter as pontuações, mas reiniciar a partida
    jogadorAtualIndex = 0;
    partidaEncerrada = false;
    conteudos.shuffle(Random());
    mostrandoPreparacao = true;
    update();
  }
  
  /// Zera a pontuação de todos os jogadores
  void zerarPontuacao() {
    print('🧹 Zerando pontuações');
    for (var jogador in jogadores) {
      jogador.score = 0;
    }
    update();
  }
  
  // --------------------------------
  // Helpers
  // --------------------------------
  
  /// Retorna a cor de fundo apropriada para o estado atual do jogo
  Color getBackgroundColor() {
    if (partidaEncerrada) return Colors.white;
    if (mostrandoPreparacao) return AppThemes.primaryRegular;
    return Colors.white;
  }
  
  /// Retorna a lista de jogadores ordenada por pontuação
  List<PlayerModel> get jogadoresOrdenadosPorPontuacao {
    final listaOrdenada = List<PlayerModel>.from(jogadores);
    listaOrdenada.sort((a, b) => b.score.compareTo(a.score));
    return listaOrdenada;
  }
}
