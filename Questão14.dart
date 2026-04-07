import 'dart:io';

main(){
  List vetor1 = [];
  List vetor2 = [];
  List vetor3 = [];
  int v1 = 0 ;
  int v2 = 0;


  print("Digite o tamanho do 1° vetor: ");
  v1 = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < v1; i++) {
    print("Digite o ${i+1}° número: ");
    vetor1.add(int.parse(stdin.readLineSync()!));
  }

  print("Digite o tamanho do 2° vetor: ");
  v2 = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < v2; i++) {
    print("Digite o ${i+1}° número: ");
    vetor2.add(int.parse(stdin.readLineSync()!));
  }

  vetor3.addAll(vetor2);
  vetor3.addAll(vetor1);
  vetor3.sort();

  print("Vetor ordenado" + vetor3.toString());
}