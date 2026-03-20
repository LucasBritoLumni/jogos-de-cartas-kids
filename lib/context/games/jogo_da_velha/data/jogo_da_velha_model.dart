
enum SimboloJogador { xis, circulo, vazio }

class Jogador {
  final String nome;
  int vitorias;
  SimboloJogador simbolo;
  bool jaJogou;

  Jogador({
    required this.nome,
    this.vitorias = 0,
    this.simbolo = SimboloJogador.vazio,
    this.jaJogou = false,
  });
}

class JogoDaVelhaModel {
  final List<Jogador> jogadores;
  late Jogador jogador1;
  late Jogador jogador2;
  List<List<SimboloJogador>> tabuleiro;
  bool jogoTerminado;
  Jogador? vencedor;
  bool todosJogaram;

  JogoDaVelhaModel({
    required this.jogadores,
    required this.jogador1,
    required this.jogador2,
  })  : tabuleiro = List.generate(3, (_) => List.generate(3, (_) => SimboloJogador.vazio)),
        jogoTerminado = false,
        vencedor = null,
        todosJogaram = false;

  void fazerJogada(int linha, int coluna, Jogador jogador) {
    if (jogoTerminado || tabuleiro[linha][coluna] != SimboloJogador.vazio) return;

    tabuleiro[linha][coluna] = jogador.simbolo;
    verificarVitoria();
  }

  void verificarVitoria() {
    // Linhas
    for (int i = 0; i < 3; i++) {
      if (_verificaLinha(i)) return;
    }

    // Colunas
    for (int i = 0; i < 3; i++) {
      if (_verificaColuna(i)) return;
    }

    // Diagonais
    if (_verificaDiagonalPrincipal()) return;
    if (_verificaDiagonalSecundaria()) return;

    // Empate
    if (tabuleiro.every((linha) => linha.every((celula) => celula != SimboloJogador.vazio))) {
      jogoTerminado = true;
      vencedor = null;
    }
  }

  bool _verificaLinha(int i) {
    if (tabuleiro[i][0] != SimboloJogador.vazio &&
        tabuleiro[i][0] == tabuleiro[i][1] &&
        tabuleiro[i][1] == tabuleiro[i][2]) {
      _finalizarComVencedor(tabuleiro[i][0]);
      return true;
    }
    return false;
  }

  bool _verificaColuna(int i) {
    if (tabuleiro[0][i] != SimboloJogador.vazio &&
        tabuleiro[0][i] == tabuleiro[1][i] &&
        tabuleiro[1][i] == tabuleiro[2][i]) {
      _finalizarComVencedor(tabuleiro[0][i]);
      return true;
    }
    return false;
  }

  bool _verificaDiagonalPrincipal() {
    if (tabuleiro[0][0] != SimboloJogador.vazio &&
        tabuleiro[0][0] == tabuleiro[1][1] &&
        tabuleiro[1][1] == tabuleiro[2][2]) {
      _finalizarComVencedor(tabuleiro[0][0]);
      return true;
    }
    return false;
  }

  bool _verificaDiagonalSecundaria() {
    if (tabuleiro[0][2] != SimboloJogador.vazio &&
        tabuleiro[0][2] == tabuleiro[1][1] &&
        tabuleiro[1][1] == tabuleiro[2][0]) {
      _finalizarComVencedor(tabuleiro[0][2]);
      return true;
    }
    return false;
  }

  void _finalizarComVencedor(SimboloJogador simbolo) {
    jogoTerminado = true;
    vencedor = [jogador1, jogador2].firstWhere((j) => j.simbolo == simbolo);
    vencedor!.vitorias++;
    jogador1.jaJogou = true;
    jogador2.jaJogou = true;
  }

  void reiniciarTabuleiro() {
    tabuleiro = List.generate(3, (_) => List.generate(3, (_) => SimboloJogador.vazio));
    jogoTerminado = false;
    vencedor = null;
  }

  void reiniciarJogo() {
    reiniciarTabuleiro();
    for (var jogador in jogadores) {
      jogador.jaJogou = false;
    }
    todosJogaram = false;
  }

  void zerarPontuacao() {
    for (var jogador in jogadores) {
      jogador.vitorias = 0;
      jogador.jaJogou = false;
    }
    reiniciarJogo();
  }
}