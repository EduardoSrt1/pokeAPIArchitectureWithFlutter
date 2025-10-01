import 'package:flutter/material.dart';
import 'package:poke_api_architecture/module/pokedex/controller/pokedex_controller.dart';
import 'package:poke_api_architecture/module/pokedex/di/controller.dart';

class PokedexView extends StatefulWidget {
  const PokedexView({super.key});

  @override
  State<PokedexView> createState() => _PokedexViewState();
}

class _PokedexViewState extends State<PokedexView> {
  late PokedexController pokedexController;

  @override
  initState() {
    super.initState();

    pokedexController = PokedexControllerDI.getInstance(setState: setState);

    pokedexController.fetchPokemons();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: pokedexController.pokemons.length,
        itemBuilder: (context, index) {
          return Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        Text(
                          "Pokemon: ${pokedexController.pokemons[index].nome}",
                        ),
                        Text(
                          "Pokedéx N°: ${pokedexController.pokemons[index].numero}",
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Image.network(
                      pokedexController.pokemons[index].imagem!,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextField(
          decoration: InputDecoration(
            labelText: 'Pesquisar Pokémon',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) {
            pokedexController.filtrarPokemonsPorNome(value);
          },
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
