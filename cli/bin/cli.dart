import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:command_runner/command_runner.dart';

const version = '0.0.1';
void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'wikipedia') {
    //Passer tous les arguments *après* 'wikipedia' à la fonction searchWikipedia
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(
      inputArgs,
    ); //Appeller searchWikipedia (Pas besoin de 'await' ici pour main)
  } else {
    printUsage();
  }
}

void printUsage() {
  print(
    "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'",
  );
}

Future<String> getWikipediaArticle(String articleTitle) async {
  final client = http.Client(); //créer un client http
  final url = Uri.https(
    'en.wikipedia.org', // Domaine de l'API wikipedia
    '/api/rest_v1/page/summary/$articleTitle', // Chemin de l'api pour le sommaire de l'article
  );
  final response = await client.get(url); // Création de la requête HTTP

  if (response.statusCode == 200) {
    return response
        .body; //Retourn le corps de la requête (request body) si elle a réussi
  } else {
    //Retourne un message d'erreur si la requête a échoués
    return 'Error: Failed to fetch article "$articleTitle". Status code : ${response.statusCode}';
  }
}

void searchWikipedia(List<String>? arguments) async {
  late String? articleTitle;

  // Si l'utilisateur n'a pas passé d'arguments, requête un titre d'article
  if (arguments == null || arguments.isEmpty) {
    print("Please Provide an article title.");
    final inputFromStdin = stdin.readLineSync();
    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print("No article title provided. Exiting.");
      return; //Quitte la fonction si l'entrée n'est pas valide
    }
    articleTitle = inputFromStdin;
  } else {
    // Sinon, concaténez les arguments en une seule chaîne de caractères
    articleTitle = arguments.join(' ');
  }

  print('Looking up articles about "$articleTitle". Please wait.');
  //Appeler l'API et attendre le résultat
  var articleContent = await getWikipediaArticle(articleTitle);
  print(
    articleContent,
  ); //Afficher la réponse de l'entiereté de l'article (en json raw pour l'instant)
}
