class Pokemon {
  String nome;
  String imagem;
  int numero;

  Pokemon({required this.nome, required this.imagem, required this.numero});

  String? getNome() {
    return nome;
  }

  static Pokemon fromJson(Map<String, dynamic> json) {
    var nomeMinusculo = json['name'];

    var nomeMaiusculo =
        nomeMinusculo[0].toUpperCase() + nomeMinusculo.substring(1);

    return Pokemon(
      nome: nomeMaiusculo,
      imagem: json['sprites']['front_default'],
      numero: json['id'],
    );
  }
}
