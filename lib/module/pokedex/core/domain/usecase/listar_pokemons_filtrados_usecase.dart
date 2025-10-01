import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';
import 'package:poke_api_architecture/module/pokedex/data/repository/listar_pokemons_filtrados_repository.dart';

class ListarPokemonsFiltradosUsecase {
  final ListarPokemonsFiltradosRepository listarPokemonsFiltradosRepository;

  ListarPokemonsFiltradosUsecase({
    required this.listarPokemonsFiltradosRepository,
  });

  Future<List<Pokemon>> call(String nome) async {
    return await listarPokemonsFiltradosRepository(nome);
  }
}
