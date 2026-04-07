void main() { 
 int n, cont; 
 bool achou; 
 String resultado; 
 List<int> vetor, jaContados; 
 
 n = 10; 
 vetor = [3, 8, 5, 3, 8, 7, 3, 7, 3, 7]; 
 jaContados = []; 
 
 for (int i=0; i<n; i++) { 
   achou = false; 
   
   for (int j=0; j<jaContados.length; j++) { 
     if (vetor[i] == jaContados[j]) { 
       achou = true; 
     } 
   } 
 
   if (achou == false) { 
     jaContados.add(vetor[i]); 
     cont = 0; 
     
     for (int k=0; k<n; k++) { 
       if (vetor[i] == vetor[k]) { 
         cont = cont + 1; 
       } 
     } 
     
     print(vetor[i].toString() + " - " + cont.toString()); 
   } 
 } 
} 