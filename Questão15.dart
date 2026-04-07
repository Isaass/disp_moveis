import 'dart:io';

main() {
  int n = 0;
  double peso;
  double pesoMin;
  double pesoMax;
  String continuar = "S";
  bool encontrou;

  List pesos = [];

  print("Digite a quantidade de bois: ");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    print("Digite o peso do boi $i: ");
    peso = double.parse(stdin.readLineSync()!);
    pesos.add(peso);
  }

  while (continuar == "S") {
    print("Digite o peso mínimo para pesquisa: ");
    pesoMin = double.parse(stdin.readLineSync()!);

    print("Digite o peso máximo para pesquisa: ");
    pesoMax = double.parse(stdin.readLineSync()!);

    if (pesoMin > pesoMax) {
      double aux = pesoMin;
      pesoMin = pesoMax;
      pesoMax = aux;
    }

    encontrou = false;
    print("Bois no intervalo de peso informado:");

    for (int i = 0; i < n; i++) {
      if (pesos[i] >= pesoMin && pesos[i] <= pesoMax) {
        print("Boi: " + i.toString() + " | Peso: " + pesos[i].toString());
        encontrou = true;
      }
    }

    if (encontrou == false) {
      print("Nenhum boi encontrado nesse intervalo.");
    }

    print("Deseja fazer outra pesquisa? (S/N)");
    continuar = stdin.readLineSync()!.toUpperCase();
  }
}
