function [X,R,Z,Y] = Exercise_25_X(alpha_prime, lda, eps, N, T) % N et T sont déjà fixés avec comme valeurs N = 12 et T = 144

s = rng;

[~,R,Z,Y] = inputs_generator_non_spatial(alpha_prime,lda,eps,N,T);

rng(s)
K=2;

X = rand(N,T);  %draw of X
for i = 1:N
    for j = 1:T  
        PX1ij_YZ = (1 - ((1-lda)^(Z(i,1:K)*Y(1:K,j)))*(1-eps)); 
        %disp("la proba de la ligne"); disp(i); disp (" et de la colonne"); disp(j)
        %disp(PX1ij_YZ)
        X(i,j) = (X(i,j) < PX1ij_YZ );
    end 
end


%R = betarnd(bAlpha, bBeta, 1, 1); 

%for k = 1:K 
     %R(1,k) = betarnd(bAlpha + sum(Y(k,:)), bBeta + T - sum(Y(k,:)));  %** posterior p(r | T, #active) ~ Beta(a + #active, b + T - #active) 
%end


disp('X equals :'); disp(X);
disp('Y equals :'); disp(Y);
disp('Z equals :'); disp(Z);
disp("R equals : "); disp(R);
