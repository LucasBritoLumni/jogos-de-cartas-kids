import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:brinca_junto/core/components/snackbar/snackbar.dart';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

class PlayersController extends GetxController {
  List<PlayerModel> players = [];
  TextEditingController name = TextEditingController();
  List<Color> usedColors = [];
  bool isLoading = true;
  bool hasInMemory = false;
  String route = '';

  Color _generateUniqueRandomColor() {
    Random random = Random();
    Color color;

    do {
      color = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    } while (usedColors.contains(color));

    usedColors.add(color);
    return color;
  }

  void setPlayer() {
    if (players.any((player) => player.name == name.text)) {
      AppSnackBar.warning(messageText: "Já existe um jogador com esse nome");
      return;
    }

    Color color = _generateUniqueRandomColor();
    players.add(PlayerModel(name: name.text, score: 0, color: color, id: 0));
    name.clear();
    update();
  }

  void removePlayer(PlayerModel player) {
    players.remove(player);
    update();
    if (hasInMemory) {
      savePlayersToMemory();
    }
  }

  void savePlayersToMemory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> playersData = players.map((player) {
      return '${player.name}|${player.color.value}|${player.id}';
    }).toList();
    await prefs.setStringList('playersData', playersData);
  }

  Future<void> loadPlayersFromMemory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // await prefs.remove('playersData');
    List<String> playersData = prefs.getStringList('playersData') ?? [];

    players = playersData.map((data) {
      final parts = data.split('|');
      final name = parts[0];
      final colorValue = int.parse(parts[1]);
      final id = int.parse(parts[2]);

      return PlayerModel(
        id: id,
        name: name,
        score: 0,
        color: Color(colorValue),
      );
    }).toList();

    if (players.isNotEmpty) {
      hasInMemory = true;
      // Adiciona as cores já usadas
      usedColors.addAll(players.map((player) => player.color));
    } else {
      hasInMemory = false;
    }

    isLoading = false;
    update();
  }

  @override
  void onInit() {
    route = Get.arguments['route'];
    loadPlayersFromMemory();
    super.onInit();
  }
}
