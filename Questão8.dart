import 'dart:io';

main() {
  int codigo = 0;
  String? curso = "";
  String? nome = "";
  String? sexo = "";
  int pontuacao = 0;
  List codigos = [];
  List nomes = [];
  List pontos = [];
  int menorPontuacao = 5001;
  String nomeMenorM = "";
  int maiorPontuacaoSI = -1;
  int codigoMaiorMSI = 0;
  int totalM = 0;
  int totalF = 0;
  int totalCandidatos = 0;
  double percF;
  double percM;

  while (true) {
    print("Digite o código: 0000 para encerrar o programa");
    codigo = int.parse(stdin.readLineSync()!);

    if (codigo == 0000) {
      break;
    }

    do {
      print("Digite o Curso: (CC ou SI) ");
      curso = stdin.readLineSync();
      curso = curso!.toUpperCase();
    } while (curso != "CC" && curso != "SI");

    print("Digite o seu nome");
    nome = stdin.readLineSync();

    do {
      print("Digite o seu sexo(M ou F): ");
      sexo = stdin.readLineSync();
      sexo = sexo!.toUpperCase();
    } while (sexo != "M" && sexo != "F");

    do {
      print("Digite a Pontuaçao: (0-5000) ");
      pontuacao = int.parse(stdin.readLineSync()!);
    } while (pontuacao < 0 || pontuacao > 5000);

    totalCandidatos++;

    if (sexo == "M") {
      totalM++;
    } else {
      totalF++;
    }

    if (sexo == "M" && pontuacao < menorPontuacao) {
      menorPontuacao = pontuacao;
      nomeMenorM = nome!;
    }

    if (sexo == "M" && curso == "SI" && pontuacao > maiorPontuacaoSI) {
      maiorPontuacaoSI = pontuacao;
      codigoMaiorMSI = codigo;
    }

    if (curso == "CC" && pontuacao > 2500) {
      codigos.add(codigo);
      nomes.add(nome);
      pontos.add(pontuacao);
    }
  }

  print("O Código, nome e pontuação dos candidatos independentes do sexo para o curso de Ciência da Computação que fizeram mais de 2500 pontos.",);
  for (int i = 0; i < codigos.length; i++) {
    print("Codigo: ${codigos[i]}");
    print("Nome: ${nomes[i]}");
    print("Pontuação: ${pontos[i]}");
  }

  print("Nome do candidato do sexo masculino que teve a menor pontuação geral:",);
  print(nomeMenorM);

  print("Código do candidato do sexo masculino que teve a maior pontuação no curso de Sistemas de Informação:",);
  print(codigoMaiorMSI);

  percM = (totalM/ totalCandidatos) * 100;
  percF = (totalF /totalCandidatos) * 100;
  
  print("O percentual geral de candidatos do sexo Masculino e Feminino inscritos no vestibular:");
  print("Masculino: " + percM.toString() +"%");
  print("Feminino: " + percF.toString() + "%");
}
