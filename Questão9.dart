main() {
  String n_string;
  int n_parte1;
  int n_parte2;

  for (int numero = 1000; numero <= 9999; numero++) {
    n_string = numero.toString();

    n_parte1 = int.parse(n_string.substring(0, 2));
    n_parte2 = int.parse(n_string.substring(2, 4));

    int soma = n_parte1 + n_parte2;

    if (soma*soma == numero) {
      print(numero);
    }
  }
}
