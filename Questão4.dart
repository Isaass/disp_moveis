import 'dart:io';

main() {
  String? matricula;
  String? nome;
  String? sexo = "";
  int counter_alunos = 0;
  double media_turma = 0;
  double soma_medias = 0;
  double media = 0;
  int faltas = 0;
  int aprovado = 0;
  double percentual_aprovados = 0;
  double maiorMediaM = 0;
  double maiorMediaF = 0;
  String? matriculaMaiorMediaM;
  String? matriculaMaiorMediaF;
  double somaMediaF = 0;
  int counter_mulheres = 0;
  double mediaFeminino = 0;

  while (true) {
    print("Digite sua matrícula:");
    matricula = stdin.readLineSync();

    if (matricula == '00000') {
      break;
    }

    print("Digite seu nome");
    nome = stdin.readLineSync();

    do {
      print("Digite seu sexo(M ou F): ");
      sexo = stdin.readLineSync();
      sexo = sexo!.toUpperCase();
    } while (sexo != "M" && sexo != "F");

    double soma = 0;

    for (int i = 0; i < 3; i++) {
      print("Digite a sua ${i + 1}° nota");
      double nota = double.parse(stdin.readLineSync()!);
      soma += nota;
    }

    print("Digite o número de faltas do aluno: ");
    faltas = int.parse(stdin.readLineSync()!);

    counter_alunos++;
    media = soma / 3;
    soma_medias += media;

    if (sexo == "F") {
      somaMediaF += media;
      counter_mulheres++;
    }

    if (media >= 7 && faltas <= 18) {
      aprovado++;
      if (sexo == "M" && media > maiorMediaM) {
        maiorMediaM = media;
        matriculaMaiorMediaM = matricula;
      }

      if (sexo == "F" && media > maiorMediaF) {
        maiorMediaF = media;
        matriculaMaiorMediaF = matricula;
      }
    }
  }
  ;
  media_turma = soma_medias / counter_alunos;
  percentual_aprovados = (aprovado / counter_alunos) * 100;
  mediaFeminino = somaMediaF / counter_mulheres;

  print("Media da turma: " + media_turma.toString());
  print("Percentual de aprovados: " + percentual_aprovados.toString() + "%");
  print("Matricula aluno masculino com maior media e que foi aprovado: " +matriculaMaiorMediaM.toString(),);
  print("Matricula aluno feminino com maior média e que foi aprovado: " +matriculaMaiorMediaF.toString(),);
  print("Media das alunas: " + mediaFeminino.toString());
}
