import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';
import 'package:poke_api_architecture/util/database.dart';

class ListarPokemonsRepository {
  final Database database;

  ListarPokemonsRepository({required this.database});

  Future<List<Pokemon>> call() async {
    return database.fetchPokemons();
  }
}
