List<int> somarVetores(List<int> v1, List<int> v2) { 
 List<int> v3; 
 v3 = []; 
  for (int i=0; i<v1.length; i++) { 
   v3.add(v1[i]+v2[i]); 
 } 
  return v3; 
} 
 
int somarElementos(List<int> v) { 
 int soma; 
 soma = 0; 
  for (int i=0; i<v.length; i++) { 
   soma = soma+v[i]; 
 } 
  return soma; 
} 
 
void main() { 
 int somaTotal; 
 List<int> vetor1, vetor2, vetor3; 
 
 vetor1 = [2,4,6,8,10]; 
 vetor2 = [1,3,5,7,9]; 
 
 vetor3 = somarVetores(vetor1, vetor2); 
 somaTotal = somarElementos(vetor3); 
 
print(vetor3.toString()); 
print(somaTotal.toString());} 