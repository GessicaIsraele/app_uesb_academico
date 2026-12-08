import 'pessoa.dart';
import 'ano.dart';

class Aluno extends Pessoa with Ano {
  String _matricula;
  double _nota1;
  double _nota2;

  Aluno({
    required String nome,
    required String matricula,
    required int anoLetivo,
    required double nota1,
    required double nota2,
  }) : _matricula = matricula,
       _nota1 = nota1,
       _nota2 = nota2,
       super(nome) {
    this.anoLetivo = anoLetivo;
    this.matricula = matricula;
    this.nota1 = nota1;
    this.nota2 = nota2;
  }

  // Getter e setter da matrícula
  String get matricula => _matricula;

  set matricula(String valor) {
    if (valor.trim().isEmpty || !RegExp(r'^\d+$').hasMatch(valor)) {
      throw ArgumentError('Matrícula inválida.');
    }

    _matricula = valor;
  }

  // Getter e setter da primeira nota
  double get nota1 => _nota1;

  set nota1(double valor) {
    if (valor < 0 || valor > 10) {
      throw ArgumentError('A nota 1 deve estar entre 0 e 10.');
    }

    _nota1 = valor;
  }

  // Getter e setter da segunda nota
  double get nota2 => _nota2;

  set nota2(double valor) {
    if (valor < 0 || valor > 10) {
      throw ArgumentError('A nota 2 deve estar entre 0 e 10.');
    }

    _nota2 = valor;
  }

  // Cálculo da média das notas
  double get media => (nota1 + nota2) / 2;

  // Converte o objeto Aluno em Map
  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'matricula': matricula,
      'anoLetivo': anoLetivo,
      'nota1': nota1,
      'nota2': nota2,
    };
  }

  // Reconstrói um objeto Aluno a partir de um Map
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String,
      matricula: map['matricula'] as String,
      anoLetivo: map['anoLetivo'] as int,
      nota1: (map['nota1'] as num).toDouble(),
      nota2: (map['nota2'] as num).toDouble(),
    );
  }
}
