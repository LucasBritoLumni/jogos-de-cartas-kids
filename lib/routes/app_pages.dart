import 'package:brinca_junto/context/games/game-home/page/games_home_page.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/bindings/jogo_da_memoria_binding.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/categorias/page/jogo_da_memoria_categorias_page.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/level/page/jogo_da_memoria_level_page.dart';
import 'package:brinca_junto/context/games/jogo_da_memoria/partida/page/jogo_da_memoria_partida_page.dart';
import 'package:brinca_junto/context/games/jogo_da_velha/bindings/jogo_da_velha_binding.dart';
import 'package:brinca_junto/context/games/jogo_da_velha/partida/page/jogo_da_velha_page.dart';
import 'package:brinca_junto/context/games/mimicalizando/categorias/page/mimicalizando_categorias_page.dart';
import 'package:brinca_junto/context/games/mimicalizando/partida/page/mimicalizando_partida_page.dart';
import 'package:brinca_junto/context/games/perguntas_biblicas/bindings/perguntas_biblicas_binding.dart';
import 'package:brinca_junto/context/games/perguntas_biblicas/categorias/page/perguntas_biblicas_categorias_page.dart';
import 'package:brinca_junto/context/games/perguntas_biblicas/level/page/perguntas_biblicas_level_page.dart';
import 'package:brinca_junto/context/games/perguntas_biblicas/partida/page/perguntas_biblicas_partida_page.dart';
import 'package:brinca_junto/context/games/quem_sou_eu/bindings/quem_sou_eu_biding.dart';
import 'package:brinca_junto/context/games/quem_sou_eu/categorias/page/quem_sou_eu_categorias_page.dart';
import 'package:brinca_junto/context/games/quem_sou_eu/level/page/quem_sou_eu_level_page.dart';
import 'package:brinca_junto/context/games/quem_sou_eu/partida/page/quem_sou_eu_partida_page.dart';
import 'package:brinca_junto/context/games/quiz_do_milhao/bindings/quiz_do_milhao_binding.dart';
import 'package:brinca_junto/context/games/quiz_do_milhao/categorias/page/quiz_do_milhao_categorias_page.dart';
import 'package:brinca_junto/context/games/quiz_do_milhao/level/page/quiz_do_milhao_level_page.dart';
import 'package:brinca_junto/context/games/quiz_do_milhao/partida/page/quiz_do_milhao_partida_page.dart';
import 'package:brinca_junto/context/home/page/home_page.dart';
import 'package:brinca_junto/context/hora-da-leitura/home/page/livros_home_page.dart';
import 'package:brinca_junto/context/hora-da-leitura/simples/page/simples_page.dart';
import 'package:brinca_junto/context/payment_subscription/binding/payment_subscription_binding.dart';
import 'package:brinca_junto/context/payment_subscription/page/payment_subscription_page.dart';
import 'package:brinca_junto/context/players/pages/players_page.dart';
import 'package:brinca_junto/context/splash/pages/splash_page.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splashPage,
      page: () => const SplashPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.paymentSubscriptionPage,
      page: () => const PaymentSubscriptionPage(),
      binding: PaymentSubscriptionBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.homePage,
      page: () => const HomePage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.homePageGames,
      page: () => const GamesHomePage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.playersPage,
      page: () => const PlayersPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.mimicalizandoCategorias,
      page: () => const MimicalizandoCategoriasPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.mimicalizandoPartida,
      page: () => const MimicalizandoPartidaPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.homePageBooks,
      page: () => const HomePageBooks(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.simplesLeitura,
      page: () => const SimplesPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.jogoDaVelha,
      page: () => const JogoDaVelhaPage(),
      binding: JogoDaVelhaBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.jogoDaMemoria,
      page: () => const JogoDaMemoriaCategoriasPage(),
      binding: JogoDaMemoriaBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.jogoDaMemoria,
      page: () => const JogoDaMemoriaCategoriasPage(),
      binding: JogoDaMemoriaBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.jogoDaMemoriaLevel,
      page: () => const JogoDaMemoriaLevelPage(),
      binding: JogoDaMemoriaBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.jogoDaMemoriaPartida,
      page: () => const JogoDaMemoriaPartidaPage(),
      binding: JogoDaMemoriaBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quemSouEuCategorias,
      page: () => const QuemSouEuCategoriasPage(),
      binding: QuemSouEuBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quemSouEuPartida,
      page: () => const QuemSouEuPartidaPage(),
      binding: QuemSouEuBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quemSouEuLevel,
      page: () => const QuemSouEuLevelPage(),
      binding: QuemSouEuBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.perguntasBiblicasCategorias,
      page: () => const PerguntasBiblicasCategoriasPage(),
      binding: PerguntasBiblicasBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.perguntasBiblicasLevel,
      page: () => const PerguntasBiblicasLevelPage(),
      binding: PerguntasBiblicasBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.perguntasBiblicasPartida,
      page: () => const PerguntasBiblicasPartidaPage(),
      binding: PerguntasBiblicasBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quizDoMilhaoCategorias,
      page: () => const QuizDoMilhaoCategoriasPage(),
      binding: QuizDoMilhaoBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quizDoMilhaoLevel,
      page: () => const QuizDoMilhaoLevelPage(),
      binding: QuizDoMilhaoBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.quizDoMilhaoPartida,
      page: () => const QuizDoMilhaoPartidaPage(),
      binding: QuizDoMilhaoBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}
