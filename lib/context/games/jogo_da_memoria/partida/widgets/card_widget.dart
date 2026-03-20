import 'package:brinca_junto/context/games/jogo_da_memoria/partida/controller/jogo_da_memoria_partida_controller.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/partida/data/model/card_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'dart:math' show sin, pi;

class CardWidget extends StatefulWidget {
  final CardModel card;
  final int index;

  const CardWidget({
    Key? key,
    required this.card,
    required this.index,
  }) : super(key: key);

  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _shakeAnimation;
  late Animation<double> _flipAnimation;
  Worker? _errorWorker;
  Worker? _matchWorker;
  bool _isDisposed = false;
  bool _isFrontVisible = false;
  bool _oldVisibleState = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _shakeAnimation = Tween<double>(begin: 0.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticIn,
      ),
    );
    
    _flipAnimation = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    // Observa se a carta está com erro para iniciar a animação
    _errorWorker = ever(
      Get.find<JogoDaMemoriaPartidaController>().cartasComErro,
      (List<int> cartas) {
        if (_isDisposed) return;
        if (cartas.contains(widget.index)) {
          if (_animationController.isAnimating) {
            _animationController.stop();
          }
          if (!_isDisposed) {
            _animationController.forward().then((_) {
              if (!_isDisposed) {
                _animationController.reverse();
              }
            });
          }
        }
      },
    );
    
    // Observa mudanças de visibilidade da carta para animação de flip
    _matchWorker = ever(
      Get.find<JogoDaMemoriaPartidaController>().cartasComAcerto,
      (Set<int> cartas) {
        if (_isDisposed) return;
        if (cartas.contains(widget.index)) {
          // Reproduzir som de acerto aqui
          // Método para chamar quando tiver implementação de áudio
          _playMatchSound();
        }
      },
    );
    
    // Configura o estado inicial da animação baseado no estado inicial da carta
    _isFrontVisible = widget.card.isVisible;
    _oldVisibleState = widget.card.isVisible;
  }

  void _playMatchSound() {
    // Implementação futura de som de acerto
    // AudioService.playSound('match.mp3');
  }

  void _playErrorSound() {
    // Implementação futura de som de erro
    // AudioService.playSound('error.mp3');
  }

  @override
  void didUpdateWidget(CardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Se o estado de visibilidade da carta mudar, anima o flip
    if (oldWidget.card.isVisible != widget.card.isVisible) {
      _oldVisibleState = oldWidget.card.isVisible;
      _animateFlip();
    }
  }
  
  void _animateFlip() {
    if (widget.card.isVisible && !_oldVisibleState) {
      // Virar para frente (mostrar conteúdo)
      _animationController.reset();
      _animationController.forward();
      setState(() {
        _isFrontVisible = true;
      });
    } else if (!widget.card.isVisible && _oldVisibleState) {
      // Virar para trás (esconder conteúdo)
      _animationController.forward().then((_) {
        if (!_isDisposed) {
          _animationController.reset();
          setState(() {
            _isFrontVisible = false;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _isDisposed = true; // Marcar como descartado antes de qualquer ação
    if (_errorWorker != null) {
      _errorWorker!.dispose(); // Cancela o observador
      _errorWorker = null;
    }
    if (_matchWorker != null) {
      _matchWorker!.dispose();
      _matchWorker = null;
    }
    _animationController.stop();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JogoDaMemoriaPartidaController>();
    final bool comErro = controller.cartasComErro.contains(widget.index);
    final bool comAcerto = controller.cartasComAcerto.contains(widget.index);
    
    // Ângulo de rotação para efeito de flip
    final double angle = _flipAnimation.value;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        // Aplica efeito de tremida quando tem erro
        final shakeOffset = _shakeAnimation.value * (comErro ? sin(_animationController.value * 3 * pi) : 0);
        
        return Transform.translate(
          offset: Offset(shakeOffset, 0),
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () {
          if (!widget.card.isMatched && !widget.card.isVisible && controller.podeVirarCarta) {
            controller.virarCarta(widget.index);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.all(comAcerto ? 12 : 4),
          child: AnimatedBuilder(
            animation: _flipAnimation,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // Perspectiva
                  ..rotateY(widget.card.isVisible ? angle : pi),
                child: widget.card.isVisible
                    // Face frontal (conteúdo da carta)
                    ? Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()..rotateY(0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: comErro ? Colors.red.withOpacity(0.3) : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                            border: Border.all(
                              color: comAcerto
                                  ? Colors.green
                                  : comErro
                                      ? Colors.red
                                      : Colors.transparent,
                              width: comAcerto || comErro ? 2 : 1,
                            ),
                          ),
                          child: Center(
                            key: const ValueKey('front'),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (widget.card.isMatched)
                                    const Icon(
                                      Icons.check_circle_outline,
                                      color: Colors.green,
                                      size: 24,
                                    ),
                                  Text(
                                    widget.card.titulo,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: comErro ? Colors.red : 
                                            comAcerto ? Colors.green : 
                                            Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    // Face traseira (verso da carta)
                    : Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()..rotateY(pi),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppThemes.primaryRegular,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Center(
                            key: ValueKey('back'),
                            child: Icon(
                              Icons.question_mark,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
              );
            },
          ),
        ),
      ),
    );
  }
}