import 'dart:convert';
import 'dart:io';

import 'package:dio_challenge/classes/Pessoa.dart';
import 'package:dio_challenge/exception/input_exception.dart';

void execute() {
  var pessoa = Pessoa();

  print("Digite seu nome: ");
  String nome = stdin.readLineSync(encoding: utf8) ?? "";
  pessoa.setName(nome);

  print("Digite sua altura: ");
  String? alturaString = stdin.readLineSync(encoding: utf8);
  double altura = double.tryParse(alturaString ?? '0') ?? 0.0;
  pessoa.setHeight(altura);

  print("Digite seu peso: ");
  String? pesoString = stdin.readLineSync(encoding: utf8);
  double peso = double.tryParse(pesoString ?? '0') ?? 0.0;
  pessoa.setWeight(peso);

  if (nome == "" || altura == 0.0 || peso == 0.0) {
    throw Utils();
  }

  //Calculo do IMC
  double? imc = peso / (altura * altura);
  double? imcAredondado = (imc * 100).roundToDouble() / 100;

  print("Nome: $nome; Altura: $altura; Peso: $peso");
  print("Seu IMC: $imcAredondado");

  //Classificações
  if (imc < 16) {
    print("Sua classificação é magreza severa");
  } else if (imc < 17) {
    print("Sua classificação é magreza moderada");
  } else if (imc < 18.5) {
    print("Sua classificação é magreza leve");
  } else if (imc < 25) {
    print("Sua classificação é saudável");
  } else if (imc < 30) {
    print("Sua classificação é sobrepeso");
  } else if (imc < 35) {
    print("Sua classificação é obesidade grau I");
  } else if (imc < 40) {
    print("Sua classificação é obesidade grau II (severa)");
  } else {
    print("Sua classificação é obesidade grau III (mórbida)");
  }
}
