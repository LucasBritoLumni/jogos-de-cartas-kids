import 'dart:convert';
import 'dart:developer';
import 'package:brinca_junto/core/components/alerts/alerts.dart';
import 'package:brinca_junto/core/components/snackbar/snackbar.dart';
import 'package:brinca_junto/core/util/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ServicesApi {
  final String baseUrl = AppApiUrl().baseUrlApp;

  Future<dynamic> getRequest(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http.get(url).timeout(const Duration(seconds: 20));
    log(url.toString());
    log(response.body);
    return _processResponse(response);
  }

  // Método para requisições POST
  Future<dynamic> postRequest(
      String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http
        .post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        )
        .timeout(const Duration(seconds: 20));


    return _processResponse(response);
  }


  dynamic _processResponse(http.Response response) {
    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      String status = body['status'];
      String message = body['message'] ?? "";

      switch (status) {
        case 'SUCCESS':
          return body;
        case 'ERROR':
          AppSnackBar.error(messageText: message);
          return null;
        case 'ALERT':
          AppAlertsDialog.alertMenssagemStatusWithBtn(
            message: message,
            type: body['type'],
            title: body['title'],
            context: Get.overlayContext!,
            route: body['route'],
          );

          return null; // Ou uma estrutura de erro específica
        default:
          AppSnackBar.error(messageText: 'Erro inesperado.');
          return null; // Ou uma estrutura de erro específica
      }
    } else {
      AppSnackBar.error(messageText: 'Erro de rede: ${response.statusCode}');
      return null; // Ou uma estrutura de erro específica
    }
  }
}
