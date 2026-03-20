Prompt — Jogo da Memória (BrincaJunto)

🎯 Objetivo:

Criar um jogo da memória divertido e educativo, onde cada jogador tenta formar pares de cartas virando duas por vez.

⸻

🧱 Estrutura de telas/ fluxo (recomendado)

    📦jogo_da_memoria
    ┣ 📂bindings
    ┃ ┗ 📜jogo_da_memoria_binding.dart
    ┣ 📂partida
    ┃ ┣ 📂controller
    ┃ ┃ ┗ 📜jogo_da_memoria_partida_controller.dart
    ┃ ┣ 📂page
    ┃ ┃ ┗ 📜jogo_da_memoria_partida_page.dart
    ┃ ┗ 📂widgets
    ┃ ┃ 
    ┗ 📜jogo_da_memoria_rules.md

⸻

✅ Regras do jogo
    1.  Primeiro deve selecionar quantas categorias quiser, assim como no lib/context/games/mimicalizando. As categorias e os conteudos estão no assets/json/games/mimicalizando
	2.	O jogo é iniciado com um conjunto embaralhado de cartas viradas para baixo, deve ter a quantidade de cards baseado no tamanho da tela, por exemplo se a tela só cabe 3 cards na vertical e 5 na horizontal, totaliza então 15 cards, não pode ter card fora do campo de visão da tela. deve oferecer para o jogador selecionar qual nível ele quer(fácil: 4 pares, médio: 6, difícil: 8+), se ele escolher "difícil" , então os cards vão ter um tamanho menor para caber na tela, se ele escolher fácil cards vão ficar em um tamanho maior na tela, para encaixar no tamanho todo da tela. Se o jogadore escolher mais de uma categoria, então embaralhe os cards colocando vairas categorias ao mesmo tempo. Se ele escolher que quer ver 6 cards por vez, e tem um total de 60 cads, ele pode jogar até 10 partidas então. mas também deve ter um botão escrito finalizar na app bar nos actions para poder encerrar o jogo e exibir o ranking.
	3.	Cada jogador joga um turno por vez, virando duas cartas.
	4.	Se as cartas forem iguais, o jogador:
    .   Faz uma animação que junta as cartas e remove do baralho
	•	jogador ganha um ponto
	•	Continua jogando
	5.	Se forem diferentes:
    .   As cartas piscam em vermelho e dá uma "tremidinha"
	•	As cartas voltam a ficar viradas para baixo
	•	O turno passa para o próximo jogador da fila
	6.	O jogo termina quando todas as cartas forem combinadas.
	7.	Ao final, é exibido um ranking de jogadores, ordenado por número de acertos.

⸻

🧩 Fluxo do jogo
	1.	Tela de jogadores
	•	Lista os jogadores participantes (como nos outros jogos)
    2.	Tela de categorias (como no lib/context/games/mimicalizando)
	•	Lista as as categorias  
    2.	Tela de selecionar o nível
	•	Listar todos o níveis para o usuário 
	2.	Tela do tabuleiro
	•	Exibe todas as cartas viradas
	•	A cada turno:
	•	Mostra quem está jogando
	•	Permite virar duas cartas
	•	Aplica regras de acerto ou erro
	3.	Tela de resultado
	•	Ranking com nome e pontuação
	•	Botão “Jogar novamente” (mantém os jogadores)
	•	Botão “Zerar pontuação” (opcional)

⸻

🧠 Funcionalidades

Cartas
	•	As cartas terão pares correspondentes
	•	Podem conter ícones, emojis, animais, letras ou temas específicos
	•	Tema varia de acordo com o que o usuário escolheu

Jogadores
	•	O sistema suporta 2 ou mais jogadores
	•	Pontuação individual salva em memória
	•	Rodízio de jogadores automático após erro

Animações
	•	Flip de carta com o flip_card
	•	Delay breve entre mostrar e esconder cartas

Armazenamento
	•	Jogadores e pontuação em memória


✅ Regras avançadas 
	•	Tempo de partida (cronômetro)
	•	Modo solo com contagem de movimentos
	•	Escolha de temas (animais, formas, cores)
	•	Dificuldade (fácil: 4 pares, médio: 6, difícil: 8+)
