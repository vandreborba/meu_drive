// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appNome => 'Meu Drive';

  @override
  String get inicialTitulo => 'Minhas pastas';

  @override
  String get verificandoMotor => 'Preparando o sincronizador...';

  @override
  String get iniciandoMotor => 'Iniciando o sincronizador...';

  @override
  String get nenhumaPasta => 'Nenhuma pasta sincronizada ainda.';

  @override
  String get explorarCelular => 'Explorar o celular';

  @override
  String get permissaoTitulo => 'Acesso aos arquivos';

  @override
  String get permissaoTexto =>
      'Para sincronizar e navegar pelas pastas do celular, conceda acesso a todos os arquivos.';

  @override
  String get concederPermissao => 'Conceder acesso';

  @override
  String get configuracao => 'Configuração';

  @override
  String get diagnostico => 'Diagnóstico';

  @override
  String get atualizar => 'Atualizar';

  @override
  String get erroTitulo => 'Algo deu errado';

  @override
  String get tentarNovamente => 'Tentar novamente';

  @override
  String get recarregar => 'Recarregar pastas';

  @override
  String get rescan => 'Verificar mudanças agora';

  @override
  String get pausada => 'Pausada';

  @override
  String get sincronizando => 'Sincronizando';

  @override
  String get sincronizado => 'Sincronizado';

  @override
  String get erroPasta => 'Erro';

  @override
  String get estadoDesconhecido => 'Desconhecido';

  @override
  String get atualizadoEm => 'Atualizado em';

  @override
  String get sincronizadoCom => 'Sincronizado com';

  @override
  String get sincronizandoCom => 'Sincronizando com';

  @override
  String get semConexao => 'Sem conexão';

  @override
  String get procurandoComputadores => 'Procurando computadores…';

  @override
  String get offlineSemSincronizacao => 'Offline — sem sincronização';

  @override
  String get ultimaSincronizacaoEm => 'Última sincronização em';

  @override
  String get ok => 'OK';

  @override
  String get portaGui => 'Endereço do motor';

  @override
  String get portaInvalida => 'Porta inválida.';

  @override
  String get salvar => 'Salvar';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get logDiagnostico => 'Registro do diagnóstico';

  @override
  String get copiarLog => 'Copiar registro';

  @override
  String get logCopiado => 'Registro copiado.';

  @override
  String get arquivoNaoAbrir => 'Não foi possível abrir o arquivo.';

  @override
  String get vazio => 'Vazio';

  @override
  String get statusTitulo => 'Status do motor';

  @override
  String get conectado => 'Conectado';

  @override
  String get desconectado => 'Desconectado';

  @override
  String get permissaoArquivos => 'Perfil de acesso';

  @override
  String get concedido => 'Concedido';

  @override
  String get naoConcedido => 'Não concedido';

  @override
  String get acordarMotor => 'Acordar motor';

  @override
  String get pararMotor => 'Parar motor';

  @override
  String get recarregarTudo => 'Reiniciar motor';

  @override
  String get testarConexao => 'Testar conexão';

  @override
  String get logMotor => 'Log do motor';

  @override
  String get importarConfig => 'Importar do Syncthing-Fork';

  @override
  String get importarConfigTitulo => 'Importar configuração';

  @override
  String get importarConfigMensagem =>
      'Isso substitui a configuração atual do motor pela exportada do Syncthing-Fork (mesmo device ID e pastas). Continue?';

  @override
  String get motorParadoTexto =>
      'O motor está parado. Toque em acordar para retomar a sincronização.';

  @override
  String get gerenciar => 'Gerenciar';

  @override
  String get pastasCompartilhadas => 'Pastas compartilhadas';

  @override
  String get esteAparelho => 'Este aparelho';

  @override
  String get tudoSincronizado => 'Tudo sincronizado';

  @override
  String get sincronizandoAgora => 'Sincronizando...';

  @override
  String get sincronizacaoPausada => 'Sincronização pausada';

  @override
  String get itens => 'itens';

  @override
  String get nPastas => 'pastas';

  @override
  String get nArquivos => 'arquivos';

  @override
  String get geral => 'Geral';

  @override
  String get tema => 'Tema';

  @override
  String get temaSistema => 'Sistema';

  @override
  String get temaClaro => 'Claro';

  @override
  String get temaEscuro => 'Escuro';

  @override
  String get nomeDesteAparelho => 'Nome deste aparelho';

  @override
  String get sincronizacao => 'Sincronização';

  @override
  String get pausarSincronizacao => 'Pausar sincronização';

  @override
  String get manterSincronizado => 'Manter sincronizado';

  @override
  String get detectarMudancas => 'Detectar mudanças automaticamente';

  @override
  String get verificarACada => 'Verificar a cada';

  @override
  String get ajuda => 'Ajuda';

  @override
  String get ajudaManterSincronizado =>
      'Ligado: o Meu Drive mantém o motor de sincronização rodando e ativo em segundo plano (aparece uma notificação de que está sincronizando). Desligado: a sincronização é pausada — nada é enviado nem recebido —, mas os arquivos continuam no aparelho e nada é apagado.';

  @override
  String get ajudaDetectarMudancas =>
      'Ligado: o motor observa as pastas em tempo real e sincroniza assim que um arquivo é criado, alterado ou apagado (sincronização quase instantânea). Desligado: economiza um pouco de bateria, e as mudanças passam a ser encontradas apenas na verificação periódica (opção \"Verificar a cada\").';

  @override
  String get ajudaVerificarACada =>
      'De quanto em quanto tempo o motor faz uma varredura completa nas pastas para procurar mudanças. Serve de reforço quando a detecção em tempo real está desligada ou deixa passar algum evento. Em \"Desativado\", o motor só verifica quando você tocar em \"Verificar mudanças agora\".';

  @override
  String get verComo => 'Ver como';

  @override
  String get modoLista => 'Lista';

  @override
  String get modoGrade => 'Grade';

  @override
  String get ordenarPor => 'Ordenar por';

  @override
  String get ordenarNome => 'Nome';

  @override
  String get ordenarData => 'Data de modificação';

  @override
  String get ordenarTamanho => 'Tamanho';

  @override
  String get ordemCrescente => 'Crescente';

  @override
  String get ordemDecrescente => 'Decrescente';

  @override
  String get tamanhoMiniaturas => 'Tamanho das miniaturas';

  @override
  String get miniaturaPequena => 'Pequenas';

  @override
  String get miniaturaMedia => 'Médias';

  @override
  String get miniaturaGrande => 'Grandes';

  @override
  String get abrirCom => 'Abrir com outro app';

  @override
  String get ampliada => 'Ampliada';

  @override
  String get toqueParaAmpliar => 'Toque duas vezes para ampliar';

  @override
  String get maisOpcoes => 'Mais opções';

  @override
  String get mostrarOcultos => 'Mostrar arquivos ocultos';

  @override
  String get ocultarOcultos => 'Ocultar arquivos ocultos';

  @override
  String get armazenamento => 'Armazenamento';

  @override
  String get armazenamentoAparelho => 'Armazenamento do aparelho';

  @override
  String get compartilhado => 'Compartilhado';

  @override
  String get livres => 'livres';

  @override
  String get emUso => 'em uso';

  @override
  String get backup => 'Backup';

  @override
  String get novaVersao => 'Nova versão disponível:';

  @override
  String get atualizarApp => 'Atualizar agora';

  @override
  String get baixandoAtualizacao => 'Baixando...';

  @override
  String get permitirInstalar =>
      'Permita \"instalar apps desconhecidos\" para o Meu Drive e toque de novo.';

  @override
  String get verificarAtualizacoes => 'Verificar atualizações';

  @override
  String get tudoAtualizado => 'Você está na versão mais recente.';

  @override
  String get erroAtualizacao => 'Não foi possível verificar atualizações.';

  @override
  String get exportarConfig => 'Exportar configurações';

  @override
  String get exportarConfigFeito =>
      'Configurações exportadas para backups/syncthing/config.zip';

  @override
  String get exportarConfigFalhou =>
      'Não foi possível exportar as configurações.';

  @override
  String get exportarConfigOk => 'Configurações exportadas.';

  @override
  String get desativado => 'Desativado';

  @override
  String get hora => 'hora';

  @override
  String get horas => 'horas';

  @override
  String get avancado => 'Avançado';

  @override
  String get compartilhamento => 'Compartilhamento';

  @override
  String get pastaRecebidos => 'Pasta dos arquivos recebidos';

  @override
  String get pastaRecebidosAjuda =>
      'Quando você toca em \"Compartilhar\" em outro app e escolhe o Meu Drive, o arquivo é salvo nesta pasta. Escolha uma pasta (ou subpasta) dentro de uma pasta compartilhada para que o arquivo também seja sincronizado com os outros dispositivos.';

  @override
  String get pastaRecebidosNaoDefinida => 'Nenhuma pasta definida';

  @override
  String get escolherPastaCompartilhada => 'Escolha a pasta compartilhada';

  @override
  String get pastaRecebidosSemPastas =>
      'Você ainda não tem pastas compartilhadas. Adicione uma pasta em Gerenciar para poder escolher onde salvar os arquivos recebidos.';

  @override
  String get pastaRecebidosDefinida => 'Pasta de destino definida.';

  @override
  String get pastaRecebidosRemovida => 'Pasta de destino removida.';

  @override
  String get removerPastaRecebidos => 'Remover pasta de destino';

  @override
  String get abaPastas => 'Pastas';

  @override
  String get abaComputadores => 'Computadores';

  @override
  String get adicionarPasta => 'Adicionar pasta';

  @override
  String get nomeDaPasta => 'Nome da pasta';

  @override
  String get escolherPasta => 'Escolher pasta';

  @override
  String get usarEstaPasta => 'Usar esta pasta';

  @override
  String get caminhoDaPasta => 'Caminho';

  @override
  String get tipoPasta => 'Tipo';

  @override
  String get tipoEnviarReceber => 'Enviar e receber';

  @override
  String get tipoSomenteEnviar => 'Somente enviar';

  @override
  String get tipoSomenteReceber => 'Somente receber';

  @override
  String get pausarPasta => 'Pausar';

  @override
  String get compartilharCom => 'Compartilhar com';

  @override
  String get compartilhadaCom => 'dispositivo(s)';

  @override
  String get excluir => 'Excluir';

  @override
  String get excluirPastaTitulo => 'Excluir pasta';

  @override
  String get excluirPastaMensagem =>
      'Isso remove a pasta da sincronização (os arquivos não são apagados). Continuar?';

  @override
  String get meuIdTitulo => 'Meu ID neste aparelho';

  @override
  String get copiarId => 'Copiar ID';

  @override
  String get idCopiado => 'ID copiado.';

  @override
  String get mostrarQr => 'Mostrar QR';

  @override
  String get adicionarComputador => 'Adicionar computador';

  @override
  String get colarIdDispositivo => 'Device ID do computador';

  @override
  String get nomeDoComputador => 'Nome do computador';

  @override
  String get escanearQr => 'Escanear QR';

  @override
  String get removerComputador => 'Remover computador';

  @override
  String get renomear => 'Renomear';

  @override
  String get nenhumComputador => 'Nenhum computador adicionado.';

  @override
  String get nenhumaPastaGerenciar =>
      'Nenhuma pasta. Toque em + para adicionar.';

  @override
  String get idInvalido => 'Device ID inválido.';

  @override
  String get faseVerificando => 'Verificando';

  @override
  String get fasePrecisaPermissao => 'Precisa de permissão';

  @override
  String get faseIniciando => 'Iniciando';

  @override
  String get faseConectado => 'Conectado';

  @override
  String get faseParado => 'Parado';

  @override
  String get faseErro => 'Erro';

  @override
  String get buscar => 'Buscar';

  @override
  String get buscarDica => 'Buscar arquivos';

  @override
  String get buscarInstrucao =>
      'Digite o nome de um arquivo para procurar em todo o armazenamento.';

  @override
  String get nenhumResultado => 'Nenhum arquivo encontrado.';

  @override
  String get nResultados => 'resultados';

  @override
  String get ultimosArquivos => 'Últimos arquivos';

  @override
  String get nenhumRecente => 'Nenhum arquivo recente.';

  @override
  String get abrirPasta => 'Abrir a pasta';

  @override
  String get opcoesItem => 'Opções';

  @override
  String get informacoes => 'Informações';

  @override
  String get compartilhar => 'Compartilhar';

  @override
  String get copiarCaminho => 'Copiar caminho';

  @override
  String get caminhoCopiado => 'Caminho copiado.';

  @override
  String get itemExcluido => 'Item excluído.';

  @override
  String get falhaExcluir => 'Não foi possível excluir.';

  @override
  String get falhaRenomear => 'Não foi possível renomear.';

  @override
  String get falhaCompartilhar => 'Não foi possível compartilhar.';

  @override
  String get nomeInvalido => 'Nome inválido.';

  @override
  String get nomeJaExiste => 'Já existe um item com esse nome.';

  @override
  String get infoNome => 'Nome';

  @override
  String get infoTipo => 'Tipo';

  @override
  String get infoTamanho => 'Tamanho';

  @override
  String get infoModificado => 'Modificado em';

  @override
  String get infoCaminho => 'Caminho';

  @override
  String get tipoPastaNome => 'Pasta';

  @override
  String get tipoArquivoNome => 'Arquivo';

  @override
  String excluirItemMensagem(String nome) {
    return 'Excluir \"$nome\"? Se estiver em uma pasta sincronizada, a exclusão também será aplicada nos outros dispositivos.';
  }

  @override
  String conviteAparelhoTitulo(String nome) {
    return '$nome quer se conectar a este aparelho';
  }

  @override
  String conviteAparelhoTexto(String codigo) {
    return 'Aceite só se você reconhece este aparelho. Código: $codigo';
  }

  @override
  String get conviteNomeAparelho => 'Nome do aparelho';

  @override
  String conviteAparelhoAceito(String nome) {
    return '$nome adicionado. As pastas compartilhadas por ele aparecerão aqui.';
  }

  @override
  String convitePastaTitulo(String nome) {
    return 'Pasta \"$nome\" compartilhada com você';
  }

  @override
  String convitePastaTexto(String aparelhos) {
    return 'Oferecida por $aparelhos.';
  }

  @override
  String conviteOndeSalvar(String nome) {
    return 'Onde salvar \"$nome\"?';
  }

  @override
  String conviteConfirmarLocal(String caminho) {
    return 'A pasta será salva em:\n$caminho';
  }

  @override
  String convitePastaAceita(String nome) {
    return 'Pasta \"$nome\" adicionada. Sincronizando...';
  }

  @override
  String get conviteAceitar => 'Aceitar';

  @override
  String get conviteAgoraNao => 'Agora não';

  @override
  String get apresentadorTitulo =>
      'Conectar também aos aparelhos que ele conhece';

  @override
  String get apresentadorTexto =>
      'Este aparelho passa a sincronizar direto com os outros aparelhos das pastas em comum, sem precisar adicioná-los um a um. Ligue só para um aparelho de confiança que fica sempre ligado, como o seu PC.';

  @override
  String get apresentadorSelo => 'conecta aos outros';

  @override
  String get apresentadorLigar => 'Conectar aos aparelhos que ele conhece';

  @override
  String get apresentadorDesligar => 'Parar de conectar aos aparelhos dele';
}
