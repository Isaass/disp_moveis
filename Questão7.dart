import 'dart:math'; 
 
void main() { 
 int numero, den, passo, exp, fat; 
 double x, soma; 
  numero = 10; 
 x = 2.0; 
 soma = 0.0; 
 den = 1; 
 passo = 1; 
 
 for (int i=1; i<=numero; i++) { 
   exp = i+1; 
   fat = 1; 
   
   for (int j=1; j<=den; j++) { 
     fat = fat*j; 
   } 
 
   soma = soma + (pow(x, exp) / fat); 
 
   if (den == 4) { 
     passo = -1; 
   } else if (den == 1) { 
     passo = 1; 
   } 
   
   den = den + passo; 
 } 
  print(soma); 
}