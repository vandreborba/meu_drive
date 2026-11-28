import 'package:flutter_test/flutter_test.dart';
import 'package:meu_drive/dados/modelos/convite_syncthing.dart';

// Exemplos tirados da documentação oficial do REST do Syncthing
// (cluster-pending-devices-get / cluster-pending-folders-get).
void main() {
  const joe = 'P56IOI7-MZJNU2Y-IQGDREY-DM2MGTI-MGL3BXN-PQ6W5BM-TBBZ4TJ-XZWICQ2';
  const jane = 'DOVII4U-SQEEESM-VZ2CVTC-CJM4YN5-QNV7DCU-5U3ASRL-YVFG6TH-W5DV5AA';

  test('ConviteAparelho lê nome e abrevia o ID', () {
    final convite = ConviteAparelho.doJson(joe, {
      'time': '2020-03-18T11:43:07Z',
      'name': 'Friend Joe',
      'address': '192.168.1.2:22000',
    });
    expect(convite.id, joe);
    expect(convite.nome, 'Friend Joe');
    expect(convite.idCurto, 'P56IOI7');
  });

  test('ConviteAparelho sem nome usa o ID abreviado', () {
    expect(ConviteAparelho.doJson(joe, {'name': ''}).nome, 'P56IOI7');
  });

  test('ConvitePasta junta quem ofereceu e usa o primeiro rótulo', () {
    final convite = ConvitePasta.doJson('cpkn4-57ysy', {
      'offeredBy': {
        joe: {'time': '2020-03-18T11:43:07Z', 'label': "Joe's folder"},
        jane: {'time': '2020-03-01T10:12:13Z', 'label': "Jane's and Joe's folder"},
      },
    });
    expect(convite.id, 'cpkn4-57ysy');
    expect(convite.rotulo, "Joe's folder");
    expect(convite.oferecidaPor, [joe, jane]);
  });

  test('ConvitePasta sem rótulo usa o ID da pasta', () {
    final convite = ConvitePasta.doJson('abcde-fghij', {
      'offeredBy': {joe: {'label': ''}},
    });
    expect(convite.rotulo, 'abcde-fghij');
  });
}
