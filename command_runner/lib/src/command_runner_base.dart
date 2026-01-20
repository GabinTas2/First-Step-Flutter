class CommandRunner{
  /// Exécuter la logique de l'application en ligne de commande avec les arguments donnés
  Future<void> run(List<String> input) async{
    print('CommandRunner received arguments: $input');
  }
}