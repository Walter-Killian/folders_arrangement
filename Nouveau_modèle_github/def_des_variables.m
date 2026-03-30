K = 15;

% Définition des types
xType      = coder.typeof(0,[N,1],[1,0]);         % vecteur N x 1
vType      = coder.typeof(0,[N,1,2],[1,1,0]);     % matrice N x 1 x 2
yType      = coder.typeof(0,[K,1],[1,0]);         % vecteur K x 1
ZType      = coder.typeof(0,[N,K],[1,1]);         % matrice N x K
sigmaUType = 0;                                   % scalaire
sigmaVType = 0;                                   % scalaire
phiType    = coder.typeof(0,[N,K],[1,1]);         % matrice N x K