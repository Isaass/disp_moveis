void main() { 
 int numero, seq1, seq2, seq3; 
  numero = 25; 
 seq1 = 1; 
 seq2 = 5; 
 seq3 = 100; 
 
 for (int i=1; i<=numero; i++) { 
   if (i%3 == 1) { 
     print(seq1); 
     seq1 = seq1*2; 
   } else if (i%3 == 2) { 
     print(seq2); 
     seq2 = seq2+5; 
   } else { 
     print(seq3); 
     seq3 = seq3-10; 
   } 
 } 
} 