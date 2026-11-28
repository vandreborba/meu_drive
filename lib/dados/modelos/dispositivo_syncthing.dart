/// Um dispositivo (computador/celular) que sincroniza com o motor.
class DispositivoSyncthing {
  final String id;
  final String nome;

  /// "Apresentador" (`introducer` no Syncthing): este aparelho apresenta
  /// automaticamente os outros aparelhos das pastas que compartilha conosco.
  final bool apresentador;

  const DispositivoSyncthing({required this.id, required this.nome, this.apresentador = false});

  factory DispositivoSyncthing.doJson(Map<String, dynamic> json) {
    final id = (json['deviceID'] ?? '').toString();
    final nome = (json['name'] ?? '').toString().trim();
    return DispositivoSyncthing(
      id: id,
      nome: nome.isNotEmpty ? nome : _abreviar(id),
      apresentador: json['introducer'] == true,
    );
  }

  static String _abreviar(String id) {
    if (id.length <= 7) return id;
    return id.substring(0, 7).toUpperCase();
  }

  /// Serializa no mesmo formato lido por [doJson] (para o cache local).
  Map<String, dynamic> paraJson() => {'deviceID': id, 'name': nome, 'introducer': apresentador};

  /// ID abreviado, como o Syncthing mostra na interface.
  String get idCurto => _abreviar(id);
}
