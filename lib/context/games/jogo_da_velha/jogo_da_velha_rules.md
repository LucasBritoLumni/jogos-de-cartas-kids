Estou criando um novo jogo para meu app de jogos infantis chamado Jogo da Velha (Tic_Tac_Toe), com as seguintes características e regras:


 Regras principais do jogo
	1.	O jogo suporta vários jogadores.
	2.	A cada partida, 2 jogadores jogam entre si.
	3.	O jogador vencedor continua na próxima partida jogando contra o próximo jogador da fila.
	4.	Em caso de empate, os 2 jogadores saem e os 2 seguintes entram, caso não tenha outros dois, ou caso ao todo tenha 3 jogadores por exemplo, reseta o game e os jogadores que empataram jogam novamente para tentar tirar o empate.
	5.	O jogo deve continuar até todos os jogadores participarem pelo menos uma vez.
	6.	Ao final da rodada (quando todos jogaram), exibir o ranking de pontuação com:
	•	Nome do jogador
	•	Número de vitórias
	7.	Botão “Jogar novamente” deve:
	•	Reiniciar a ordem dos jogadores
	•	Manter a pontuação
	•	Recomeçar os duelos entre os jogadores
	8.	O botão “Zerar ranking” deve aparecer como opcional (caso queira limpar tudo)

⸻

🧱 Estrutura de telas/ fluxo (recomendado)

    📦jogo_da_velha
    ┣ 📂bindings
    ┃ ┗ 📜jogo_da_velha_binding.dart
    ┣ 📂partida
    ┃ ┣ 📂controller
    ┃ ┃ ┗ 📜jogo_da_velha_partida_controller.dart
    ┃ ┣ 📂page
    ┃ ┃ ┗ 📜jogo_da_velha_partida_page.dart
    ┃ ┗ 📂widgets
    ┃ ┃ 
    ┗ 📜jogo_da_velha_rules.md


	•	Exibe os 2 jogadores atuais com seus nomes e símbolos (❌ ou ⭕) no inicio da página
	•	Tabuleiro 3x3 clicável
	•	Lógica de vitória/empate
	•	Após o fim da partida, mostra quem venceu ou se empatou
	•	Avança automaticamente para a próxima dupla
	3.	Tela de Ranking
	•	Lista de jogadores ordenados por número de vitórias
	•	Botão “Jogar novamente” (recomeça os duelos com ranking preservado)
	•	Botão “Zerar ranking” (opcional)

⸻

🧠 Comportamentos importantes
	•	O jogador que vence continua.
	•	O jogador que perde sai da vez, e o próximo entra.
	•	O jogo continua até que todos tenham jogado pelo menos uma vez.
	•	Após cada rodada, o ranking é atualizado.

🎯 Objetivo final

Criar um jogo simples, divertido e visualmente bonito para crianças e famílias, mantendo a pontuação entre rodadas para estimular a competição saudável e o acompanhamento da performance.