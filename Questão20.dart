import 'dart:io';

main() {
  List<List<String>> mapa = [
    ['#', '#', '#', '#', '#', '#', '#', '#', '#'],
    ['#', 'E', ' ', ' ', '#', ' ', ' ', ' ', '#'],
    ['#', ' ', '#', ' ', '#', ' ', '#', ' ', '#'],
    ['#', ' ', '#', ' ', ' ', ' ', '#', ' ', '#'],
    ['#', ' ', '#', '#', '#', ' ', '#', ' ', '#'],
    ['#', ' ', ' ', ' ', '#', ' ', ' ', 'S', '#'],
    ['#', '#', '#', '#', '#', '#', '#', '#', '#'],
  ];

  int linhaJogador = 1;
  int colunaJogador = 1;
  bool venceu = false;

  print('LABIRINTO - Comandos: W (cima), S (baixo), A (esquerda), D (direita)');
  print('Digite Q para sair do jogo.');

  while (venceu == false) {
    mostrarMapa(mapa, linhaJogador, colunaJogador);

    print('Digite um comando: ');
    String comando = stdin.readLineSync()!.toUpperCase();

    if (comando == 'Q') {
      print('Jogo encerrado.');
      break;
    }

    if (comando != 'W' && comando != 'A' && comando != 'S' && comando != 'D') {
      print('Comando invalido. Use W, A, S, D ou Q.');
      continue;
    }

    int novaLinha = linhaJogador;
    int novaColuna = colunaJogador;

    if (comando == 'W') {
      novaLinha = linhaJogador - 1;
    } else if (comando == 'S') {
      novaLinha = linhaJogador + 1;
    } else if (comando == 'A') {
      novaColuna = colunaJogador - 1;
    } else if (comando == 'D') {
      novaColuna = colunaJogador + 1;
    }

    if (mapa[novaLinha][novaColuna] == '#') {
      print('Obstaculo! Escolha outro caminho.');
      continue;
    }

    linhaJogador = novaLinha;
    colunaJogador = novaColuna;

    if (mapa[linhaJogador][colunaJogador] == 'S') {
      mostrarMapa(mapa, linhaJogador, colunaJogador);
      print('Parabens! Voce encontrou a saida do labirinto.');
      venceu = true;
    }
  }
}

void mostrarMapa(List<List<String>> mapa, int linhaJogador, int colunaJogador) {
  print('');

  for (int i = 0; i < mapa.length; i++) {
    String linha = '';

    for (int j = 0; j < mapa[i].length; j++) {
      if (i == linhaJogador && j == colunaJogador) {
        linha = linha + 'P ';
      } else {
        linha = linha + mapa[i][j] + ' ';
      }
    }

    print(linha);
  }

  print('');
}
