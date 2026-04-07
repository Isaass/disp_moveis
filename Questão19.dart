import 'dart:io';

main() {
  List<List<String>> tabuleiro = [
    [' ', ' ', ' '],
    [' ', ' ', ' '],
    [' ', ' ', ' '],
  ];

  String jogadorAtual = 'X';
  int jogadas = 0;
  bool venceu = false;

  while (venceu == false && jogadas < 9) {
    mostrarTabuleiro(tabuleiro);

    print('Jogador $jogadorAtual, digite a linha (1 a 3): ');
    int linha = int.parse(stdin.readLineSync()!) - 1;

    print('Jogador $jogadorAtual, digite a coluna (1 a 3): ');
    int coluna = int.parse(stdin.readLineSync()!) - 1;

    if (linha < 0 || linha > 2 || coluna < 0 || coluna > 2) {
      print('Posicao invalida. Tente novamente.');
      continue;
    }

    if (tabuleiro[linha][coluna] != ' ') {
      print('Posicao ocupada. Tente novamente.');
      continue;
    }

    tabuleiro[linha][coluna] = jogadorAtual;
    jogadas++;

    if (verificarVitoria(tabuleiro, jogadorAtual)) {
      mostrarTabuleiro(tabuleiro);
      print('Jogador $jogadorAtual venceu!');
      venceu = true;
    } else {
      if (jogadorAtual == 'X') {
        jogadorAtual = 'O';
      } else {
        jogadorAtual = 'X';
      }
    }
  }

  if (venceu == false) {
    mostrarTabuleiro(tabuleiro);
    print('Empate! O tabuleiro foi preenchido sem vencedor.');
  }
}

void mostrarTabuleiro(List<List<String>> tabuleiro) {
  print('');
  print(' ${tabuleiro[0][0]} | ${tabuleiro[0][1]} | ${tabuleiro[0][2]} ');
  print('-----------');
  print(' ${tabuleiro[1][0]} | ${tabuleiro[1][1]} | ${tabuleiro[1][2]} ');
  print('-----------');
  print(' ${tabuleiro[2][0]} | ${tabuleiro[2][1]} | ${tabuleiro[2][2]} ');
  print('');
}

bool verificarVitoria(List<List<String>> tabuleiro, String jogador) {
  for (int i = 0; i < 3; i++) {
    if (tabuleiro[i][0] == jogador &&
        tabuleiro[i][1] == jogador &&
        tabuleiro[i][2] == jogador) {
      return true;
    }
  }

  for (int i = 0; i < 3; i++) {
    if (tabuleiro[0][i] == jogador &&
        tabuleiro[1][i] == jogador &&
        tabuleiro[2][i] == jogador) {
      return true;
    }
  }

  if (tabuleiro[0][0] == jogador &&
      tabuleiro[1][1] == jogador &&
      tabuleiro[2][2] == jogador) {
    return true;
  }

  if (tabuleiro[0][2] == jogador &&
      tabuleiro[1][1] == jogador &&
      tabuleiro[2][0] == jogador) {
    return true;
  }

  return false;
}
