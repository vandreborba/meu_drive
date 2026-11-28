import 'package:flutter_test/flutter_test.dart';
import 'package:meu_drive/dados/modelos/dispositivo_syncthing.dart';

void main() {
  test('lê o apresentador (introducer) e mantém no cache', () {
    final dispositivo = DispositivoSyncthing.doJson({
      'deviceID': 'P56IOI7-MZJNU2Y-IQGDREY-DM2MGTI-MGL3BXN-PQ6W5BM-TBBZ4TJ-XZWICQ2',
      'name': 'PC',
      'introducer': true,
    });
    expect(dispositivo.apresentador, isTrue);
    expect(DispositivoSyncthing.doJson(dispositivo.paraJson()).apresentador, isTrue);
  });

  test('sem o campo, não é apresentador', () {
    expect(DispositivoSyncthing.doJson({'deviceID': 'X', 'name': 'Y'}).apresentador, isFalse);
  });
}
