import 'package:poke_api_architecture/module/pokedex/core/domain/model/pokemon.dart';
import 'package:poke_api_architecture/module/pokedex/core/domain/usecase/listar_pokemons_filtrados_usecase.dart';
import 'package:poke_api_architecture/module/pokedex/core/domain/usecase/listar_pokemons_usecase.dart';

class PokedexController {
  bool loading = false;
  List<Pokemon> pokemons = [];

  Function setState;

  final ListarPokemonsUsecase listarPokemonsUsecase;
  final ListarPokemonsFiltradosUsecase listarPokemonsFiltradosUsecase;

  PokedexController({
    required this.listarPokemonsFiltradosUsecase,
    required this.listarPokemonsUsecase,
    required this.setState,
  });

  Future fetchPokemons() async {
    loading = true;
    setState(() {});
    pokemons = await listarPokemonsUsecase();
    loading = false;
    setState(() {});
  }

  Future filtrarPokemonsPorNome(String nome) async {
    loading = true;
    setState(() {});
    pokemons = await listarPokemonsFiltradosUsecase(nome);
    loading = false;
    setState(() {});
  }
}
