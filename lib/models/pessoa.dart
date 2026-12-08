abstract class Pessoa {
  String _nome;

  Pessoa(String nome) : _nome = '' {
    this.nome = nome;
  }

  String get nome => _nome;

  set nome(String novoNome) {
    if (novoNome.trim().isEmpty) {
      throw ArgumentError('O nome não pode ser vazio.');
    }

    _nome = novoNome;
  }
}
