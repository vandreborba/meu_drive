import 'package:flutter_test/flutter_test.dart';
import 'package:meu_drive/dados/provedores/motor_provider.dart';

void main() {
  const base = EstadoMotor(fase: FaseMotor.conectado);

  test('busca em andamento enquanto o motor inicia ou dentro do prazo', () {
    expect(base.copyWith(conectando: true).buscandoPares, isTrue);
    expect(base.copyWith(procurandoComputadores: true).buscandoPares, isTrue);
  });

  test('sem busca depois do prazo ou com computador conectado', () {
    expect(base.buscandoPares, isFalse);
    expect(
      base.copyWith(procurandoComputadores: true, temParConectado: true).buscandoPares,
      isFalse,
    );
  });
}
