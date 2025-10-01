import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';
import 'package:poke_api_architecture/util/database.dart';

class ListarPokemonsFiltradosRepository {
  final Database database;

  ListarPokemonsFiltradosRepository({required this.database});

  Future<List<Pokemon>> call(String nome) async {
    return await database.filtrarPokemonsPorNome(nome);
  }
}
