import 'package:poke_api_architecture/module/pokedex/controller/pokedex_controller.dart';
import 'package:poke_api_architecture/module/pokedex/core/domain/usecase/listar_pokemons_filtrados_usecase.dart';
import 'package:poke_api_architecture/module/pokedex/core/domain/usecase/listar_pokemons_usecase.dart';
import 'package:poke_api_architecture/module/pokedex/data/repository/listar_pokemons_filtrados_repository.dart';
import 'package:poke_api_architecture/module/pokedex/data/repository/listar_pokemons_repository.dart';
import 'package:poke_api_architecture/util/database.dart';

class PokedexControllerDI {
  static PokedexController? pokedexController;

  static PokedexController getInstance({required Function setState}) {
    final Database database = Database();
    final ListarPokemonsFiltradosRepository listarPokemonsFiltradosRepository =
        ListarPokemonsFiltradosRepository(database: database);

    final ListarPokemonsFiltradosUsecase listarPokemonsFiltradosUsecase =
        ListarPokemonsFiltradosUsecase(
          listarPokemonsFiltradosRepository: listarPokemonsFiltradosRepository,
        );

    final ListarPokemonsRepository listarPokemonsRepository =
        ListarPokemonsRepository(database: database);

    final ListarPokemonsUsecase listarPokemonsUsecase = ListarPokemonsUsecase(
      listarPokemonsRepository: listarPokemonsRepository,
    );

    pokedexController ??= PokedexController(
      listarPokemonsFiltradosUsecase: listarPokemonsFiltradosUsecase,
      listarPokemonsUsecase: listarPokemonsUsecase,
      setState: setState,
    );

    return pokedexController!;
  }
}
