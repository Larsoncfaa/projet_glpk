
param n;
param U {i in 1..n};
param A {i in 1..n};
param B;

#variable
var x{1..n} binary;

# Fonction objectif
maximize valeur_totale:sum{i in 1..n} U[i] * x[i];

#contrainte
subject to
capa: sum {i in 1..n} A[i] * x[i] <=B;

printf"----- Avant resolution ----- \n";
solve;
#display x;
#display z;

printf "solution du sac a dos :\n";
for {i in 1..n}{
    printf"object %d : x=%d\n", i, x[i];
}

printf" valeur totale: %f \n", valeur_totale;
end;
