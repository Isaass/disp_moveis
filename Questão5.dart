import 'dart:io';

main() {
  String? nome;
  String? sexo;
  double peso;
  String classificacao = '';
  int total_bebes = 0;
  int baixo_peso = 0;
  int medio_peso = 0;
  int alto_peso = 0;
  double percentual_baixo = 0;
  double percentual_medio = 0;
  double percentual_alto = 0;
  double pesoF = 0;
  String nomeMP = '';

  while (true) {
    print(
      "Digite o nome do recem nascido: (Digite SAIR para encerrar o programa)",
    );
    nome = stdin.readLineSync();
    nome = nome!.toUpperCase();

    if (nome == 'SAIR') {
      break;
    }

    do {
      print("Digite o sexo do recem nascido(M ou F): ");
      sexo = stdin.readLineSync();
      sexo = sexo!.toUpperCase();
    } while (sexo != "M" && sexo != "F");

    print("Digite o peso do recem nascido: ");
    peso = double.parse(stdin.readLineSync()!);

    if (peso >= 0 && peso <= 2) {
      classificacao = "Baixo Peso";
      baixo_peso++;
    } else if (peso > 2 && peso <= 4) {
      classificacao = "Normal";
      medio_peso++;
    } else {
      classificacao = "Alto Peso";
      alto_peso++;
    }

    total_bebes++;
    print("nome: " + nome);
    print("sexo: "+ sexo);
    print("classificaçao: " + classificacao);

    if (sexo == 'F' && peso > pesoF) {
      pesoF = peso;
      nomeMP = nome;
    }
  }

  percentual_baixo = (baixo_peso / total_bebes) * 100;
  percentual_medio = (medio_peso / total_bebes) * 100;
  percentual_alto = (alto_peso / total_bebes) * 100;

  print("maior peso feminino: " + nomeMP);
  print("percentual recem nascidos com baixo peso: " + percentual_baixo.toString() + "%");
  print("percentual recem nascidos com peso normal: " + percentual_medio.toString() + "%");
  print("percentual recem nascidos com peso alto: " + percentual_alto.toString() + "%");
}
