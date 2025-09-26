import 'package:http/http.dart' as http;



Future<void> fetchPacientes() async {
  final url = Uri.parse('htpps://pokemon.com');
  final response = await http.get(url);
  
  if(response == 200){
      print("Hola mundo");
  }
}

