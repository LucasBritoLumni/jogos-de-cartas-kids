✅ Tasks - Controller (quem_sou_eu_partida_controller.dart)

a ideia do desse game é a seguinte, o 

🧠 Inicialização e Dados
	•	Carregar os jogadores da memória (playersData)
	•	Receber os IDs das categorias selecionadas e o nível escolhido
	•	Carregar os conteúdos do jogo a partir do JSON quem-sou-eu-conteudo.json
	•	Filtrar os conteúdos pelas categorias selecionadas
	•	Embaralhar os conteúdos e limitar conforme o nível (ex: fácil = 10 palavras, médio = 15, difícil = 20+)
	•	Separar os conteúdos em uma fila (stack) para exibição um por vez

🧩 Lógica da Partida
	•	Controlar o jogador atual
	•	Iniciar o timer regressivo (ex: 60 segundos)
	•	Exibir o conteúdo atual (palavra ou personagem)
	•	Implementar acertar():
	•	Adiciona +1 ponto ao jogador
	•	Passa para o próximo conteúdo da fila
	•	Implementar pular():
	•	Apenas passa para o próximo conteúdo
	•	Ao terminar o tempo ou conteúdo, chama encerrarRodada()

🏁 Encerramento e Ranking
	•	Salvar os pontos do jogador
	•	Passar para o próximo jogador
	•	Se todos jogaram, exibir mostrarRanking = true
	•	Resetar fila de conteúdo entre os jogadores
	•	Funções: reiniciarJogo(), zerarPontuacao(), voltarParaHome()

⸻

✅ Tasks - Page (quem_sou_eu_partida_page.dart)

🎮 UI da Partida
	•	Exibir o nome do jogador atual (quem está com o celular na testa)
	•	Mostrar o conteúdo (título ou imagem) no centro da tela (grande, visível)
	•	Mostrar o timer (barra ou contagem regressiva numérica)
	•	Botão “Acertou ✅” (verde) → chama controller.acertar()
	•	Botão “Pular ↩️” (vermelho) → chama controller.pular()
	•	Action na AppBar com botão “Encerrar” → termina o jogo e vai para ranking

🏆 UI do Ranking Final
	•	Exibir o ranking com nome dos jogadores e suas pontuações
	•	Mostrar medalhas (🥇, 🥈, 🥉) para os 3 primeiros
	•	Botões:
	•	“Nova rodada” → reinicia o jogo mantendo os jogadores
	•	“Zerar Pontuação” → zera tudo
	•	“Voltar” → volta para home ou tela de jogos

⸻

💡 Extras (opcional)
	•	Adicionar animação de fundo ou vibração ao acertar/pular
	•	Som de “acerto” ou “pular” (se quiser deixar mais divertido)
	•	Tela de tutorial com instruções (uma vez por jogador)