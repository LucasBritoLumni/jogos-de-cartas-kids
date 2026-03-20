import 'dart:developer';
import 'dart:io';

import 'package:brinca_junto/core/components/snackbar/snackbar.dart';
import 'package:brinca_junto/core/services/services_api.dart';


class VersionApi {
  final ServicesApi _servicesApi = ServicesApi();

  Future<Map<String, dynamic>?> getVersion() async {
    try {
      String endpoint = Platform.isIOS
          ? 'GetAppVersion/IOS'
          : 'GetAppVersion/ANDROID';

      var body = await _servicesApi.getRequest(endpoint);

      if (body != null) {
        Map<String, dynamic> model = body["version"];
        return model;
      } else {
        return null;
      }
    } catch (e) {
      log('Erro: $e');
      AppSnackBar.error(messageText: 'Erro inesperado, tente novamente');

      return null;
    }
  }
}
