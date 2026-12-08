mixin Ano {
  int? _anoLetivo;

  int? get anoLetivo => _anoLetivo;

  set anoLetivo(int? ano) {
    final anoAtual = DateTime.now().year;

    if (ano == null || ano < 2000 || ano > anoAtual + 1) {
      throw ArgumentError('Ano letivo inválido.');
    }

    _anoLetivo = ano;
  }
}
