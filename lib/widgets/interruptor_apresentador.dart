import 'package:flutter/material.dart';

import 'package:meu_drive/l10n/gerado/app_localizations.dart';

/// Opção "conectar também aos aparelhos que ele conhece" (o `introducer` do
/// motor), com a explicação em linguagem simples.
class InterruptorApresentador extends StatelessWidget {
  final bool valor;
  final ValueChanged<bool> onMudou;

  const InterruptorApresentador({super.key, required this.valor, required this.onMudou});

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      value: valor,
      onChanged: onMudou,
      title: Text(textos.apresentadorTitulo),
      subtitle: Text(textos.apresentadorTexto),
    );
  }
}
