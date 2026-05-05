import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Paquete para peticiones
import 'dart:convert'; // Para decodificar el JSON
import 'dart:math';

void main() => runApp(const PokemonApp());

class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark), // Tema oscuro neutro
      home: const PokemonHome(),
    );
  }
}

// Modelo de datos para procesar la respuesta de la API[cite: 1]
class Pokemon {
  final String name;
  final String imageUrl;

  Pokemon({required this.name, required this.imageUrl});

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      imageUrl: json['sprites']['front_default'],
    );
  }
}

class PokemonHome extends StatefulWidget {
  const PokemonHome({super.key});

  @override
  State<PokemonHome> createState() => _PokemonHomeState();
}

class _PokemonHomeState extends State<PokemonHome> {
  late Future<Pokemon> futurePokemon;

  // Lógica asíncrona para obtener datos de internet[cite: 1]
  Future<Pokemon> fetchPokemon() async {
    final int randomId = Random().nextInt(151) + 1;
    final response = await http.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/$randomId'));

    if (response.statusCode == 200) {
      // Éxito: retornamos el objeto mapeado desde el JSON[cite: 1]
      return Pokemon.fromJson(jsonDecode(response.body));
    } else {
      // Error: lanzamos una excepción si el servidor falla[cite: 1]
      throw Exception('Error al conectar con la PokeAPI');
    }
  }

  @override
  void initState() {
    super.initState();
    futurePokemon = fetchPokemon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo (back.png)[cite: 1]
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/back.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Capa de contraste para legibilidad
          Container(color: Colors.black.withValues(alpha: 0.5)),

          // Contenido principal manejado por FutureBuilder[cite: 1]
          Center(
            child: FutureBuilder<Pokemon>(
              future: futurePokemon,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // Estado: Esperando respuesta[cite: 1]
                  return const CircularProgressIndicator(color: Colors.blueAccent);
                } else if (snapshot.hasError) {
                  // Estado: Error en la petición[cite: 1]
                  return Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white));
                } else if (snapshot.hasData) {
                  // Estado: Datos recibidos con éxito[cite: 1]
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Imagen cargada desde una URL externa[cite: 1]
                      Image.network(snapshot.data!.imageUrl, width: 280, height: 280, fit: BoxFit.contain,),
                      const SizedBox(height: 10),
                      Text(
                        snapshot.data!.name.toUpperCase(),
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3
                        ),
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          backgroundColor: Colors.blueAccent,
                        ),
                        onPressed: () {
                          setState(() {
                            futurePokemon = fetchPokemon(); // Nueva petición HTTP[cite: 1]
                          });
                        },
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        label: const Text('OTRO POKÉMON', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}