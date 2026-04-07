import 'dart:io';

main() {
  String nome = "";
  String sexo = "";
  int idade = 0;
  String experiencia = "";
  int counterM = 0;
  int counterF = 0;
  List age = [];
  int i = 0;
  int a = 0;
  int b = 0;
  String nomeMenorIdadeF = "";
  int menorIdadeF = 999;
  int soma_age = 0;
  double mediaIdadeM = 0;
  double porcentagemHmaior45 = 0;

  while (true) {
    print("Digite o seu nome: ");
    nome = stdin.readLineSync()!;
    nome = nome.toUpperCase();

    if (nome == "FIM") {
      break;
    }

    do {
      print("Digite o seu sexo(M ou F): ");
      sexo = (stdin.readLineSync()!);
      sexo = sexo.toUpperCase();
    } while (sexo != "M" && sexo != "F");

    //lETRA a
    if (sexo == "M") {
      counterM++;
    } else if (sexo == "F") {
      counterF++;
    }

    print("Digite quantos anos você tem:");
    idade = int.parse(stdin.readLineSync()!);
    do {
      print("Tem experiência no serviço? SIM ou NAO");
      experiencia = stdin.readLineSync()!;
      experiencia = experiencia.toUpperCase();
    } while (experiencia != "SIM" && experiencia != "NAO");


    if (sexo == "M" && experiencia == "SIM") {
      age.add(idade);
      i++;
    }

    if (sexo == "M" && idade > 45) {
      a++;
    }

    if (sexo == "F" && idade < 30 && experiencia == "SIM") {
      b++;
    }

    if (sexo == "F" && experiencia == "SIM") {
      if (idade < menorIdadeF) {
        menorIdadeF = idade;
        nomeMenorIdadeF = nome;
      }
    }
  }
  ;
  
  if (i > 0) {
    soma_age = age.reduce((a, b) => a + b);
    mediaIdadeM = soma_age / i;
  }

  if (counterM > 0) {
    porcentagemHmaior45 = (a / counterM) * 100;
  } 

  print("Numero de pessoas do sexo masculino: " + counterM.toString());
  print("Numero de pessoas do sexo feminino: " + counterF.toString());

  print("A idade média dos homens que já tem experiência no serviço: " + mediaIdadeM.toString());

  print("A porcentagem dos homens com mais de 45 anos com relação ao total de homens: " + porcentagemHmaior45.toString());

  print("O número de mulheres com idade inferior a 30 anos e com experiência no serviço: " +  b.toString());

  print("O nome da candidata com a menor idade e com experiência no serviço: "+ nomeMenorIdadeF);
}
