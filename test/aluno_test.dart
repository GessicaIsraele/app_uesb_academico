import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  group('Testes da classe Aluno', () {
    test('Deve criar Maria e calcular a média corretamente', () {
      final aluno = Aluno(
        nome: 'Maria',
        matricula: '1234',
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      expect(aluno.nome, 'Maria');
      expect(aluno.matricula, '1234');
      expect(aluno.media, 7.0);
    });

    test('Deve converter Aluno para Map', () {
      final aluno = Aluno(
        nome: 'Maria',
        matricula: '1234',
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      final mapa = aluno.toMap();

      expect(mapa['nome'], 'Maria');
      expect(mapa['matricula'], '1234');
      expect(mapa['nota1'], 8.0);
      expect(mapa['nota2'], 6.0);
    });

    test('Deve reconstruir Aluno a partir de Map', () {
      final mapa = {
        'nome': 'Maria',
        'matricula': '1234',
        'anoLetivo': DateTime.now().year,
        'nota1': 8.0,
        'nota2': 6.0,
      };

      final aluno = Aluno.fromMap(mapa);

      expect(aluno.nome, 'Maria');
      expect(aluno.matricula, '1234');
      expect(aluno.media, 7.0);
    });

    test('Deve rejeitar matrícula inválida', () {
      expect(
        () => Aluno(
          nome: 'Maria',
          matricula: 'ABC',
          anoLetivo: DateTime.now().year,
          nota1: 8.0,
          nota2: 6.0,
        ),
        throwsArgumentError,
      );
    });

    test('Deve rejeitar ano letivo inválido', () {
      expect(
        () => Aluno(
          nome: 'Maria',
          matricula: '1234',
          anoLetivo: DateTime.now().year + 2,
          nota1: 8.0,
          nota2: 6.0,
        ),
        throwsArgumentError,
      );
    });
  });
}
