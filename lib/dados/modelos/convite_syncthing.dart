/// Um aparelho desconhecido que tentou se conectar a este
/// (`GET /rest/cluster/pending/devices`).
class ConviteAparelho {
  final String id;
  final String nome;

  const ConviteAparelho({required this.id, required this.nome});

  /// [id] é a chave do mapa devolvido pelo REST; [json] é o valor.
  factory ConviteAparelho.doJson(String id, Map<String, dynamic> json) {
    final nome = (json['name'] ?? '').toString().trim();
    return ConviteAparelho(id: id, nome: nome.isNotEmpty ? nome : abreviarId(id));
  }

  String get idCurto => abreviarId(id);
}

/// Uma pasta que outro aparelho ofereceu e ainda não foi aceita
/// (`GET /rest/cluster/pending/folders`).
class ConvitePasta {
  /// ID técnico da pasta (precisa ser o mesmo ao aceitar).
  final String id;

  /// Nome amigável informado por quem ofereceu.
  final String rotulo;

  /// IDs dos aparelhos que ofereceram a pasta.
  final List<String> oferecidaPor;

  const ConvitePasta({required this.id, required this.rotulo, required this.oferecidaPor});

  /// [id] é a chave do mapa devolvido pelo REST; [json] é o valor.
  factory ConvitePasta.doJson(String id, Map<String, dynamic> json) {
    final ofertas = (json['offeredBy'] as Map?) ?? const {};
    final aparelhos = <String>[];
    var rotulo = '';
    ofertas.forEach((deviceId, dados) {
      aparelhos.add(deviceId.toString());
      if (rotulo.isEmpty && dados is Map) {
        rotulo = (dados['label'] ?? '').toString().trim();
      }
    });
    return ConvitePasta(
      id: id,
      rotulo: rotulo.isNotEmpty ? rotulo : id,
      oferecidaPor: List.unmodifiable(aparelhos),
    );
  }
}

String abreviarId(String id) => id.length <= 7 ? id : id.substring(0, 7).toUpperCase();
