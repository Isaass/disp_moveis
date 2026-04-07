import 'dart:io';

main() {
  int codigo = 0;
  String? nome;
  double salario_bruto;
  double salario_liquido;
  String sexo;
  int horas;
  double soma_sl_f = 0;
  double soma_sl_m = 0;
  int contF = 0;
  int contM = 0;
  double mediaMasc = 0;
  double mediaFem = 0;

  List cod = [];
  List nm = [];
  List sx = [];
  List s_b = [];
  List s_l = [];

  while (true) {
    print("Digite seu codigo: ");
    codigo = int.parse(stdin.readLineSync()!);

    if (codigo == 9999) {
      break;
    }
    cod.add(codigo);

    print("Digite o seu nome: ");
    nome = stdin.readLineSync();
    nm.add(nome);

    do {
      print("Digite o seu sexo(M ou F): ");
      sexo = (stdin.readLineSync()!);
      sexo = sexo.toUpperCase();
    } while (sexo != "M" && sexo != "F");

    sx.add(sexo);

    print("Digite o número de horas aula:");
    horas = int.parse(stdin.readLineSync()!);

    salario_bruto = horas * 12.30;

    if (sexo == "M") {
      salario_liquido = salario_bruto * 0.90;
    } else {
      salario_liquido = salario_bruto * 0.95;
    }

    s_b.add(salario_bruto);
    s_l.add(salario_liquido);
  }

  for (int i = 0; i < cod.length; i++) {
    print("Codigo: " + cod[i].toString());
    print("Nome: " + nm[i]);
    print("Salario bruto: " + s_b[i].toString());
    print("Salario liquido: " + s_l[i].toString());

    if (sx[i]== "M") {
      soma_sl_m += s_l[i];
      contM++;
    } else if (sx[i] == "F") {
      soma_sl_f += s_l[i];
      contF++;
    }
  }

  if (contM > 0) {
    mediaMasc = soma_sl_m / contM;
  }
  if (contF > 0) {
    mediaFem = soma_sl_f / contF;
  }

  print("Media dos salarios liquidos masculinos: " + mediaMasc.toString());
  print("Media dos salarios liquidos femininos: " + mediaFem.toString());
}
