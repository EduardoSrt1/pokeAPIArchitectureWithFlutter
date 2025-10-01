import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';
import 'package:poke_api_architecture/module/pokedex/data/repository/listar_pokemons_repository.dart';

class ListarPokemonsUsecase {
  final ListarPokemonsRepository listarPokemonsRepository;

  ListarPokemonsUsecase({required this.listarPokemonsRepository});

  Future<List<Pokemon>> call() async {
    return listarPokemonsRepository();
  }
}
