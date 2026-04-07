import 'dart:io';

main() {
  String numero_normal;
  String numero_invertido;

  print("Digite um número: ");
  numero_normal = stdin.readLineSync()!;
  numero_invertido = numero_normal.split('').reversed.join();
  print(numero_invertido);

}