# Jogo da Memória - Jogos de Cartas Kids

## Sobre o Jogo

Um jogo da memória clássico com três níveis de dificuldade, sistema de pontuação por jogador e temporizador.

## Funcionalidades

- **Níveis de Dificuldade**:
  - Fácil: 4 pares de cartas (30 segundos por turno)
  - Médio: 6 pares de cartas (20 segundos por turno)
  - Difícil: 8 pares de cartas (15 segundos por turno)

- **Sistema de Jogadores**:
  - Múltiplos jogadores podem participar
  - Cada jogador tem sua cor personalizada
  - Sistema de turnos durante o jogo
  - Ranking final com medalhas para os vencedores

- **Sistema de Jogo**:
  - Temporizador para limitar o tempo de cada turno
  - Animação de virada de carta com efeito 3D
  - Efeito de tremida quando o jogador erra um par
  - Destaque visual para quando acerta um par
  - Tempo bônus quando o jogador acerta um par

- **Cartas**:
  - Carregamento de cartas a partir de JSON
  - Sistema de fallback para criar cartas básicas em caso de erro
  - Layout responsivo que se adapta ao tamanho da tela

## Regras do Jogo

1. As cartas são embaralhadas e colocadas viradas para baixo
2. Na sua vez, o jogador pode virar duas cartas
3. Se encontrar um par, o jogador ganha um ponto e continua jogando
   - Um tempo extra é adicionado como bônus
4. Se errar, as cartas piscam em vermelho com efeito de tremida e a vez passa para o próximo jogador
5. Se o tempo acabar, o jogador perde a vez
6. O jogo termina quando todos os pares forem encontrados
7. No final, é exibido um ranking com pontuação dos jogadores

## Tratamento de Erros

O jogo implementa um sistema robusto de tratamento de erros:

- Verificação de estado do AnimationController antes de utilizá-lo
- Cancelamento de observadores (workers) quando o widget é destruído
- Criação de cartas de fallback se o carregamento do JSON falhar
- Verificações de índice para evitar acesso a posições inválidas no baralho

## Tecnologias Utilizadas

- Flutter para o desenvolvimento da interface
- GetX para gerenciamento de estado e rotas
- SharedPreferences para persistência de dados dos jogadores
- Animações personalizadas para melhor experiência de usuário

## Melhorias Implementadas

- Substituição do FlipCard por implementação personalizada usando AnimatedSwitcher
- Correção de vazamentos de memória com gerenciamento adequado de animações
- Adição de temporizador para aumentar o desafio
- Sistema de medalhas no ranking final
- Feedback visual melhorado para acertos e erros

## Requisitos

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

## Instalação

1. Clone o repositório
2. Execute `flutter pub get` para instalar as dependências
3. Execute `flutter run` para iniciar o jogo

## Dependências

- get: ^4.6.6
- flip_card: ^0.7.0
- cupertino_icons: ^1.0.2
