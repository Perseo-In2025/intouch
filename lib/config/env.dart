import 'package:flutter_dotenv/flutter_dotenv.dart';

// NO SE USA
class Env {

  static String get user => dotenv.env['VAR_USER'] ?? 'USUARIO PRUEBA';
  static String get password => dotenv.env['VAR_PASSWORD'] ?? 'I#D';

  static String get sistema => dotenv.env['VAR_SISTEMA_URL'] ?? '';
  static String get login => dotenv.env['VAR_MIGRACION_URL'] ?? '';
  
}