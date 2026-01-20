import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:command_runner/command_runner.dart';
void main(List<String> arguments) async {//Main est maintenant async et attend le 'runner'
  var runner = CommandRunner();//Créer une instance de mon nouveau CommandRunner
  await runner.run(arguments);//Appelle sa méthode run, en attendant son Future<void>
}
