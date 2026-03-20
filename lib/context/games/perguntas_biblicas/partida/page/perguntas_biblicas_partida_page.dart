import 'package:brinca_junto/context/games/perguntas_biblicas/partida/controller/perguntas_biblicas_partida_controller.dart';
import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PerguntasBiblicasPartidaPage extends StatelessWidget {
  const PerguntasBiblicasPartidaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PerguntasBiblicasPartidaController>(
      init: PerguntasBiblicasPartidaController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppAppBar.appBarBack(
            title: 'Perguntas Bíblicas',
            onTap: () => showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Sair do jogo?'),
                content: const Text('Deseja realmente sair do jogo? Todo o progresso será perdido.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancelar'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Get.back();
                    },
                    child: const Text('Sair'),
                  ),
                ],
              ),
            ),
          ),
          body: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            
            if (controller.partidaEncerrada) {
              return _buildTelaFinal(context, controller);
            }
            
            return _buildTelaPergunta(context, controller);
          }),
        );
      },
    );
  }
  
  Widget _buildTelaPergunta(BuildContext context, PerguntasBiblicasPartidaController controller) {
    final pergunta = controller.perguntaAtual;
    if (pergunta == null) {
      return const Center(child: Text('Erro ao carregar pergunta'));
    }
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: controller.jogadorAtual.color,
                child: Text(
                  controller.jogadorAtual.name.substring(0, 1).toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                controller.jogadorAtual.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              _buildTempoRestante(controller),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Categoria e Nível
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  pergunta.categoria,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _getNivelColor(pergunta.nivel).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _formatarNivel(pergunta.nivel),
                  style: TextStyle(
                    color: _getNivelColor(pergunta.nivel),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const Spacer(),
              
              Text(
                'Pergunta ${controller.perguntaAtualIndex.value + 1}/${controller.perguntas.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Pergunta
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pergunta:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  pergunta.pergunta,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                if (pergunta.versiculo != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.amber,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      pergunta.versiculo!,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Alternativas
          Expanded(
            child: ListView.builder(
              itemCount: pergunta.alternativas.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    if (!controller.mostrandoResposta.value) {
                      controller.selecionarAlternativa(index);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: controller.getCorAlternativa(index),
                      border: Border.all(
                        color: controller.mostrandoResposta.value && 
                               index == pergunta.respostaCorreta
                            ? Colors.green
                            : Colors.grey.shade300,
                        width: controller.mostrandoResposta.value && 
                                index == pergunta.respostaCorreta
                            ? 2
                            : 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              _getLetraAlternativa(index),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            pergunta.alternativas[index],
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                        if (controller.mostrandoResposta.value && 
                            index == pergunta.respostaCorreta)
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                        if (controller.mostrandoResposta.value && 
                            controller.alternativaSelecionada.value == index && 
                            index != pergunta.respostaCorreta)
                          const Icon(
                            Icons.cancel,
                            color: Colors.red,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          if (controller.mostrandoResposta.value) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: controller.isRespostaCorreta()
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: controller.isRespostaCorreta()
                      ? Colors.green
                      : Colors.red,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.isRespostaCorreta()
                        ? 'Parabéns! Resposta correta!'
                        : 'Resposta incorreta!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: controller.isRespostaCorreta()
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  if (controller.isRespostaCorreta()) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Pontuação: +${controller.pontuacaoRodada.value} pontos',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  if (pergunta.dica != null) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'Explicação:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pergunta.dica!,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildTelaFinal(BuildContext context, PerguntasBiblicasPartidaController controller) {
    final jogadoresPontuacao = controller.getJogadoresOrdenadosPorPontuacao();
    final vencedor = jogadoresPontuacao.first;
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Jogo Finalizado!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 16),
          
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.amber,
                width: 2,
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'Vencedor',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 16),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: vencedor.key.color,
                  child: Text(
                    vencedor.key.name.substring(0, 1).toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  vencedor.key.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${vencedor.value} pontos',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          const Text(
            'Classificação Final',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 12),
          
          Expanded(
            child: ListView.builder(
              itemCount: jogadoresPontuacao.length,
              itemBuilder: (context, index) {
                final jogador = jogadoresPontuacao[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: index == 0
                          ? Colors.amber
                          : Colors.grey.shade300,
                      width: index == 0 ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${index + 1}º',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: index == 0 ? Colors.amber : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      CircleAvatar(
                        backgroundColor: jogador.key.color,
                        child: Text(
                          jogador.key.name.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        jogador.key.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${jogador.value} pts',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Voltar ao Menu'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => controller.novoJogo(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppThemes.primaryRegular,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Jogar Novamente'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildTempoRestante(PerguntasBiblicasPartidaController controller) {
    final tempoRestante = controller.tempoRestante.value;
    final cor = tempoRestante < 10
        ? Colors.red
        : tempoRestante < 20
            ? Colors.orange
            : Colors.green;
            
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: cor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: cor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.timer,
            color: cor,
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            '$tempoRestante s',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: cor,
            ),
          ),
        ],
      ),
    );
  }
  
  String _getLetraAlternativa(int index) {
    return String.fromCharCode(65 + index); // A, B, C, D...
  }
  
  String _formatarNivel(String nivel) {
    switch (nivel.toLowerCase()) {
      case 'easy':
        return 'Fácil';
      case 'medium':
        return 'Médio';
      case 'hard':
        return 'Difícil';
      default:
        return nivel;
    }
  }
  
  Color _getNivelColor(String nivel) {
    switch (nivel.toLowerCase()) {
      case 'easy':
        return Colors.green;
      case 'medium':
        return Colors.blue;
      case 'hard':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
} 