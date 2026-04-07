import 'dart:io';

main() {
  int t1 = 0;
  int t2 = 0;
  int t3 = 0;
  int t4 = 0;

  List v1 = [];
  List v2 = [];
  List v3 = [];
  List v4 = [];
  List v5 = [];
  List intersecao = [];

  print("Digite o tamanho do vetor 1: ");
  t1 = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < t1; i++) {
    print("Digite o ${i + 1}° elemento do vetor 1: ");
    v1.add(int.parse(stdin.readLineSync()!));
  }

  print("Digite o tamanho do vetor 2: ");
  t2 = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < t2; i++) {
    print("Digite o ${i + 1}° elemento do vetor 2: ");
    v2.add(int.parse(stdin.readLineSync()!));
  }

  print("Digite o tamanho do vetor 3: ");
  t3 = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < t3; i++) {
    print("Digite o ${i + 1}° elemento do vetor 3: ");
    v3.add(int.parse(stdin.readLineSync()!));
  }

  print("Digite o tamanho do vetor 4: ");
  t4 = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < t4; i++) {
    print("Digite o ${i + 1}° elemento do vetor 4: ");
    v4.add(int.parse(stdin.readLineSync()!));
  }

  v5.addAll(v1);
  v5.addAll(v2);
  v5.addAll(v3);
  v5.addAll(v4);
  v5.sort();

  for (int i = 0; i < v1.length; i++) {
    bool emV2 = false;
    bool emV3 = false;
    bool emV4 = false;
    bool jaAdicionado = false;

    for (int j = 0; j < v2.length; j++) {
      if (v1[i] == v2[j]) {
        emV2 = true;
      }
    }

    for (int j = 0; j < v3.length; j++) {
      if (v1[i] == v3[j]) {
        emV3 = true;
      }
    }

    for (int j = 0; j < v4.length; j++) {
      if (v1[i] == v4[j]) {
        emV4 = true;
      }
    }

    for (int j = 0; j < intersecao.length; j++) {
      if (v1[i] == intersecao[j]) {
        jaAdicionado = true;
      }
    }

    if (emV2 == true && emV3 == true && emV4 == true && jaAdicionado == false) {
      intersecao.add(v1[i]);
    }
  }

  print("Vetor 1: " + v1.toString());
  print("Vetor 2: " + v2.toString());
  print("Vetor 3: " + v3.toString());
  print("Vetor 4: " + v4.toString());
  print("a) Vetor 5 ordenado: " + v5.toString());
  print("b) Interseção dos 4 vetores: " + intersecao.toString());
}
