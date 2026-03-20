import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PerguntasBiblicasLevelPage extends StatefulWidget {
  const PerguntasBiblicasLevelPage({Key? key}) : super(key: key);
  
  @override
  State<PerguntasBiblicasLevelPage> createState() => _PerguntasBiblicasLevelPageState();
}

class _PerguntasBiblicasLevelPageState extends State<PerguntasBiblicasLevelPage> {
  String selectedLevel = 'medium';

  @override
  Widget build(BuildContext context) {
    final listIdsCategorias = Get.arguments?['listIdsSelecteds'] ?? [];

    return Scaffold(
      appBar: AppAppBar.appBarBack(
        title: 'Nível de Dificuldade',
        onTap: () => Get.back(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escolha o nível de dificuldade:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildLevelCard(
                    title: 'Fácil',
                    description: 'Perguntas básicas sobre a Bíblia',
                    icon: Icons.sentiment_very_satisfied,
                    color: Colors.green,
                    level: 'easy',
                  ),
                  _buildLevelCard(
                    title: 'Médio',
                    description: 'Perguntas com nível intermediário de conhecimento bíblico',
                    icon: Icons.sentiment_satisfied,
                    color: Colors.blue,
                    level: 'medium',
                  ),
                  _buildLevelCard(
                    title: 'Difícil',
                    description: 'Perguntas desafiadoras para quem conhece bem a Bíblia',
                    icon: Icons.sentiment_dissatisfied,
                    color: Colors.red,
                    level: 'hard',
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Navegar para a tela da partida com as categorias e nível selecionados
                Get.toNamed(
                  AppRoutes.perguntasBiblicasPartida,
                  arguments: {
                    'level': selectedLevel,
                    'listIdsSelecteds': listIdsCategorias,
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppThemes.primaryRegular,
                padding: const EdgeInsets.symmetric(vertical: 12),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Continuar',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required String level,
  }) {
    final isSelected = selectedLevel == level;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedLevel = level;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? color : color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? color : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: isSelected ? color : Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: color,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
} 