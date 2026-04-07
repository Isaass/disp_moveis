main() {
  const boloPrecos = {'ovos': 5.5, 'chocolate': 7.5, 'cenoura': 6.5};

  const ordem = ['ovos', 'chocolate', 'limao'];
  double soma = 0;
  for (int i = 0; i < ordem.length; i++) {
    if (boloPrecos.containsKey(ordem[i])) {
      double preco = boloPrecos[ordem[i]] as double;
      soma += preco;
    } else {
      print(ordem[i] + "não está no cardápio");
    }
  }
  ;
  print("O valor Total foi R\$" + soma.toString());
}
