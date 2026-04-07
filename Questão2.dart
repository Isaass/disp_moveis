import 'dart:math'; 
 
void main() { 
 int num, exp, den; 
 double soma_total, resultado_posicao, bas; 
  num = 7; 
  soma_total = 0.0; 
 
 for (int i=1; i<=num; i++) { 
   bas = (2*i)+1; 
   exp = 4*i; 
   den = 5*i; 
   
   resultado_posicao = pow(bas,exp)/den; 
   
   if (i>=4 && i%2 == 0) { 
     soma_total = soma_total - resultado_posicao; 
   } else { 
     soma_total = soma_total + resultado_posicao; 
   } 
 } 
 
 print(soma_total);
}