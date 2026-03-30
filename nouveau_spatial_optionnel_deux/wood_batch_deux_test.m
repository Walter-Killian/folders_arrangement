% parameter definition
rng(1);
sw = 1; % set to 0, the code does not use the spatial dimension
default_number = 0; % if sw = 0, assign this value to all variables using the spatial dimension

lda = 0.999; %0.999
eps = 0.01;  %0.01
alpha = 0.1; % 0.4    
alpha_prime = 6/sum(1./(1:12));  
%p = 0.4; % 0.4
N = 12; %12
T = 144; %144

sigmaU = 3;
sigmaV = 3;
sigmaC = 0.1;

phi = 4;
bAlpha = 1;
bBeta = 1;

Kmax = 1;
wburn = 5;
wsample = 10;
stepNo = 10;
burnIn = 0;
  
%[X,R,Z,Y] = inputs_generator_non_spatial(alpha_prime, lda, eps, N, T);  % N et T sont déjà fixés avec comme valeurs N = 12 et T = 144
%disp(X); disp(Y); disp(Z);
%disp(R)

% [lignes, K_a_retrouver] = size(Z);
% zero_inds = find(Z==0);
% n_zeros = length(zero_inds);
% ratio_zeros = n_zeros / (lignes * K_a_retrouver);
% True_ratio_zeros = ratio_zeros * ones(size(1:stepNo));

load('C:\Users\killi\Documents\2ème année centrale\SSE\Budapest\nouveau_spatial_optionnel_deux/inputs_2001_exp1.mat', 'trainingdata')
X=trainingdata.shapes;
V=trainingdata.pos;
trainingLength = T;

%[Zpost Ypost Rpost muCTpost SigmaCTpost runTimes Kmax wburn wsample] = wood_ibp_learning_frontend_deux(X(:,1:trainingLength),V(:,1:trainingLength,:),lda,eps,sigmaU,sigmaV,phi,sigmaC,alpha,bAlpha,bBeta, Kmax, wburn, wsample, stepNo, burnIn,sw,default_number, K_a_retrouver,True_ratio_zeros,R);
[Zpost Ypost Rpost muCTpost SigmaCTpost runTimes Kmax wburn wsample] = wood_ibp_learning_frontend_deux(X(:,1:trainingLength),V(:,1:trainingLength,:),lda,eps,sigmaU,sigmaV,phi,sigmaC,alpha,bAlpha,bBeta, Kmax, wburn, wsample, stepNo, burnIn, sw, default_number);
%disp("The last R equals :")
%disp(Rpost{end})
%disp("The last Z equals :")
%disp(Zpost{end})
%disp("The R to recover equals")
%disp(R);
%disp("The Z to recover equals")
%disp(Z);
%disp("The X to recover equals")
%disp(X);
%disp("The Y to recover equals")
%disp(Y);


