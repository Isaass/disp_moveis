import 'dart:io';
import 'dart:math';

main(){
  int numero_aleatorio = 0;
  int numero_escolhido = 0;
  int minimo = 0;
  int maximo = 100;
  numero_aleatorio = Random().nextInt(100) + 1;
  //print(numero_aleatorio);

  while(true){
    print("Digite um número entre " + minimo.toString() + " e " + maximo.toString() + ":");
    numero_escolhido = int.parse(stdin.readLineSync()!);

    if(numero_aleatorio == numero_escolhido){
      print("Acertou papai. O numero era: " + numero_aleatorio.toString());
      break;
    } else if (numero_escolhido> numero_aleatorio){
      maximo = numero_escolhido;
    }else{
      minimo = numero_escolhido;
    }
  }
}