function [X,R,Z,Y] = inputs_generator_non_spatial(alpha_prime, lda, eps, N, T) % N et T sont déjà fixés avec comme valeurs N = 12 et T = 144

bAlpha = 1;
bBeta = 1;  

s = rng('shuffle');

%rng(5);

[Z,K] = ibp_generate(N,alpha_prime); % I use a function from the previous model

%disp(K)
%Y =  rand(K,T); 
%for i = 1:K % draw of Y
    %for j = 1:T
        %Y(i,j) = (Y(i,j)<p);
    %end
%end
%disp ("Y vaut")
%disp(Y)

R = betarnd(1, 1, 1, K);  
Y =  rand(K,T); 
for i = 1:K
    for j = 1:T
        Y(i,j) = (Y(i,j)< R(i));
    end
end

%rng(s);
%matrix_X = cell(6,6);
%m=0;
%for lda = 0 : 0.2 : 1
 %       n = 0;
  %      m = m+1;
   % for eps = 0 : 0.2 : 1
    %    n = n+1;
     %   r = 1;
%Sum = zeros(3,4);
%while r <= 1000
X = rand(N,T);
for i = 1:N
    for j = 1:T  
        PX1ij_YZ = (1 - ((1-lda)^(Z(i,1:K)*Y(1:K,j)))*(1-eps)); 
        %disp("la proba de la ligne"); disp(i); disp (" et de la colonne"); disp(j)
        %disp(PX1ij_YZ)
        X(i,j) = (X(i,j) < PX1ij_YZ );
    end 
end
%Sum = Sum + X;
%r = r+1;
%end
%matrix_X{m,n} = 0.001 * Sum;
 %   end 
%end

%figure;
%colormap(hot);

%for i = 1:6
%    for j = 1:6
 %       subplot(6,6,(i-1)*6+j);
  %      imagesc(matrix_X{i,j});
   %     colorbar;
    %    caxis([0 1]); 
     %   title(sprintf('\\lambda=%.1f , \\epsilon=%.1f', (i-1)*0.2, (j-1)*0.2));
    %end
%end


%R = betarnd(bAlpha, bBeta, 1, 1); 

%for k = 1:K 
     %R(1,k) = betarnd(bAlpha + sum(Y(k,:)), bBeta + T - sum(Y(k,:)));  %** posterior p(r | T, #active) ~ Beta(a + #active, b + T - #active) 
%end


%disp('X equals :'); disp(X);
%disp('Y equals :');disp(Y);
%disp('Z equals :');disp(Z);
%disp("R equals : ");disp(R);
%disp(matrix_X{3,3}); 
%disp(matrix_X{6,3});



 