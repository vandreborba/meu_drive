import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meu_drive/dados/modelos/convite_syncthing.dart';
import 'package:meu_drive/dados/provedores/motor_provider.dart';
import 'package:meu_drive/l10n/gerado/app_localizations.dart';
import 'package:meu_drive/telas/explorador_screen.dart';
import 'package:meu_drive/utils_geral/caixa_dialogo.dart';
import 'package:meu_drive/widgets/interruptor_apresentador.dart';

/// Raiz do armazenamento interno, onde começa a escolha do local da pasta.
const String _raizArmazenamento = '/storage/emulated/0';

/// Cartões com os convites recebidos: aparelhos novos querendo se conectar e
/// pastas que outros aparelhos ofereceram. Some quando não há convites.
class CartaoConvites extends ConsumerWidget {
  const CartaoConvites({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final estado = ref.watch(motorProvider);
    if (!estado.temConvites) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final convite in estado.convitesAparelhos)
          _CartaoConvite(
            icone: MdiIcons.cellphoneLink,
            titulo: textos.conviteAparelhoTitulo(convite.nome),
            detalhe: textos.conviteAparelhoTexto(convite.idCurto),
            onAceitar: () => _aceitarAparelho(context, ref, convite),
            onRecusar: () => _recusar(
              context,
              () => ref.read(motorProvider.notifier).recusarConviteAparelho(convite),
            ),
          ),
        for (final convite in estado.convitesPastas)
          _CartaoConvite(
            icone: MdiIcons.folderAccountOutline,
            titulo: textos.convitePastaTitulo(convite.rotulo),
            detalhe: textos.convitePastaTexto(
              convite.oferecidaPor.map(estado.nomeDoAparelho).join(', '),
            ),
            onAceitar: () => _aceitarPasta(context, ref, convite),
            onRecusar: () => _recusar(
              context,
              () => ref.read(motorProvider.notifier).recusarConvitePasta(convite),
            ),
          ),
      ],
    );
  }

  // ==================== AÇÕES ====================

  Future<void> _aceitarAparelho(
    BuildContext context,
    WidgetRef ref,
    ConviteAparelho convite,
  ) async {
    final textos = AppLocalizations.of(context);
    final dados = await MinhaCaixaDialogo.personalizado<({String nome, bool apresentador})>(
      context,
      (_) => _DialogoAceitarAparelho(nomeInicial: convite.nome),
    );
    if (dados == null || !context.mounted) return;
    final nomeFinal = dados.nome.trim().isEmpty ? convite.nome : dados.nome.trim();
    try {
      await ref.read(motorProvider.notifier).aceitarConviteAparelho(
            convite,
            nomeFinal,
            apresentador: dados.apresentador,
          );
      if (context.mounted) {
        MinhaCaixaDialogo.mostrarSnackBar(context, textos.conviteAparelhoAceito(nomeFinal));
      }
    } catch (e) {
      if (context.mounted) MinhaCaixaDialogo.mostrarSnackBar(context, '$e', erro: true);
    }
  }

  Future<void> _aceitarPasta(BuildContext context, WidgetRef ref, ConvitePasta convite) async {
    final textos = AppLocalizations.of(context);
    final estado = ref.read(motorProvider);
    final jaExiste = estado.pastas.any((pasta) => pasta.id == convite.id);

    String caminho = '';
    if (!jaExiste) {
      // Ela escolhe onde criar; a pasta fica numa subpasta com o nome do convite.
      final escolhido = await Navigator.of(context).push<String>(
        MaterialPageRoute<String>(
          builder: (_) => ExploradorScreen(
            caminhoInicial: _raizArmazenamento,
            titulo: textos.conviteOndeSalvar(convite.rotulo),
            selecionarPasta: true,
          ),
        ),
      );
      if (escolhido == null || !context.mounted) return;
      caminho = _caminhoDaPasta(escolhido, convite.rotulo);

      final confirmou = await MinhaCaixaDialogo.confirmar(
        context,
        titulo: textos.convitePastaTitulo(convite.rotulo),
        mensagem: textos.conviteConfirmarLocal(caminho),
        textoConfirmar: textos.conviteAceitar,
      );
      if (!confirmou || !context.mounted) return;
    }

    try {
      await ref.read(motorProvider.notifier).aceitarConvitePasta(convite, caminho);
      if (context.mounted) {
        MinhaCaixaDialogo.mostrarSnackBar(context, textos.convitePastaAceita(convite.rotulo));
      }
    } catch (e) {
      if (context.mounted) MinhaCaixaDialogo.mostrarSnackBar(context, '$e', erro: true);
    }
  }

  Future<void> _recusar(BuildContext context, Future<void> Function() acao) async {
    try {
      await acao();
    } catch (e) {
      if (context.mounted) MinhaCaixaDialogo.mostrarSnackBar(context, '$e', erro: true);
    }
  }

  /// `<escolhido>/<rótulo>`, sem caracteres inválidos em nome de pasta. Se ela
  /// já escolheu uma pasta com esse nome, usa a própria.
  static String _caminhoDaPasta(String escolhido, String rotulo) {
    final base = escolhido.endsWith('/') ? escolhido.substring(0, escolhido.length - 1) : escolhido;
    var nome = rotulo.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_').trim();
    if (nome.isEmpty) nome = 'Pasta';
    if (base.split('/').last == nome) return base;
    return '$base/$nome';
  }
}

// ==================== DIÁLOGO DE ACEITAR APARELHO ====================

class _DialogoAceitarAparelho extends StatefulWidget {
  final String nomeInicial;

  const _DialogoAceitarAparelho({required this.nomeInicial});

  @override
  State<_DialogoAceitarAparelho> createState() => _DialogoAceitarAparelhoState();
}

class _DialogoAceitarAparelhoState extends State<_DialogoAceitarAparelho> {
  late final TextEditingController _nome = TextEditingController(text: widget.nomeInicial);
  bool _apresentador = false;

  @override
  void dispose() {
    _nome.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(textos.conviteNomeAparelho),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nome, autofocus: true),
            const SizedBox(height: 12),
            InterruptorApresentador(
              valor: _apresentador,
              onMudou: (valor) => setState(() => _apresentador = valor),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(textos.cancelar),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            (nome: _nome.text, apresentador: _apresentador),
          ),
          child: Text(textos.conviteAceitar),
        ),
      ],
    );
  }
}

// ==================== CARTÃO DE UM CONVITE ====================

class _CartaoConvite extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String detalhe;
  final VoidCallback onAceitar;
  final VoidCallback onRecusar;

  const _CartaoConvite({
    required this.icone,
    required this.titulo,
    required this.detalhe,
    required this.onAceitar,
    required this.onRecusar,
  });

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final esquema = Theme.of(context).colorScheme;
    final estiloTexto = Theme.of(context).textTheme;
    return Card(
      color: esquema.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icone, color: esquema.onSecondaryContainer),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    titulo,
                    style: estiloTexto.titleMedium?.copyWith(color: esquema.onSecondaryContainer),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              detalhe,
              style: estiloTexto.bodySmall?.copyWith(
                color: esquema.onSecondaryContainer.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onRecusar, child: Text(textos.conviteAgoraNao)),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: onAceitar,
                  icon: const Icon(MdiIcons.check),
                  label: Text(textos.conviteAceitar),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
