import 'dart:convert';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intouch/config/env.dart';


Future<String?> loginService() async {
  final url = Uri.parse('${dotenv.env['VAR_MIGRACION_URL']}/auth/login');
  print('URL ${url}');
  try {
    final client = HttpClient();
    final bodyJson = json.encode({
      "usuario": "${dotenv.env['VAR_USER']}",
      "password": "${dotenv.env['VAR_PASSWORD']}",
      "sede": 1
    });

    final bodyBytes = utf8.encode(bodyJson);
    final request = await client.postUrl(url);

    request.headers.set('Content-Type', 'application/json');
    request.headers.set('Accept', 'application/json');
    request.add(bodyBytes);
    final response = await request.close();
    // Lee la respuesta
    final responseBody = await response.transform(utf8.decoder).join();

    //client.close();

    if (response.statusCode == 201) {
      final Map<String, dynamic> data = jsonDecode(responseBody);

      if (data['statusCode'] == 200 && data['code'] == 1) {
        final token = data['data']['token'] as String?;
        if (token != null && token.isNotEmpty) {
          print('✅ Token recibido: ${token.substring(0, 20)}...');
          print('Este es ek token: ${token}');
          return token;
        } else {
          print('❌ Token vacío o nulo en la respuesta.');
          return null;
        }
      } else {
        print('❌ Login fallido: ${data['message']}');
        return null;
      }
    } else if (response.statusCode == 415) {
      print(
        '🔴 ERROR 415: El backend rechaza el Content-Type. Verifica que NO incluya charset.',
      );
      return null;
    } else {
      print(
        '❌ Error HTTP: ${response.statusCode} - ${response.reasonPhrase}',
      );
      return null;
    }
  } catch (e) {
    print('💥 Excepción durante login: $e');
    return null;
  }
}

