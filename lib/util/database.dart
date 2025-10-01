import 'package:dio/dio.dart';
import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';

class Database {
  List<Pokemon> pokemons = [];
  List<Pokemon> todosPokemons = [];

  Future<List<Pokemon>> fetchPokemons() async {
    final dio = Dio();
    final response = await dio.get('https://pokeapi.co/api/v2/pokemon');

    final List results = response.data['results'];

    // for var element in results (retorno anterior)
    final lista = <Pokemon>[];
    for (var element in results) {
      final detailedResponse = await dio.get(element['url']);
      final data = detailedResponse.data;

      var pokemon = Pokemon.fromJson(data);

      lista.add(pokemon);
    }

    todosPokemons = lista;
    pokemons = lista;

    return pokemons;
  }

  Future<List<Pokemon>> filtrarPokemonsPorNome(String nome) async {
    if (nome.isEmpty) {
      pokemons = todosPokemons;
    } else {
      final results = pokemons
          .where(
            (p) =>
                p.nome != null &&
                p.nome!.toLowerCase().contains(nome.toLowerCase()),
          )
          .toList();

      pokemons = results;
    }
    return pokemons;
  }
}
