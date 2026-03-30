% parameter definition
sw = 0; % set to 0, the code does not use the spatial dimension
default_number = 0; % if sw = 0, assign this value to all variables using the spatial dimension

lda = 0.999; %0.999
eps = 0.2;  %0.01

sigmaU = 3;
sigmaV = 3;
sigmaC = 0.5;

phi = 4;
bAlpha = 1;
bBeta = 1;

alpha = 0.4; % 0.4         
  
Kmax = 1;
wburn = 5;
wsample = 10;
stepNo = 1000;
burnIn = 0;

% loading the inputs
load('C:\Users\killi\Documents\2ème année centrale\SSE\Budapest\nouveau_spatial_optionnel_deux/inputs_2001_exp1.mat', 'trainingdata')
X=trainingdata.shapes;
V=trainingdata.pos;
[N,T] = size(X);
trainingLength = T; 
% loading the lightspeed-master package
addpath(genpath('./lightspeed-master'));

[Zpost Ypost Rpost muCTpost SigmaCTpost runTimes Kmax wburn wsample] = wood_ibp_learning_frontend_deux(X(:,1:trainingLength),V(:,1:trainingLength,:),lda,eps,sigmaU,sigmaV,phi,sigmaC,alpha,bAlpha,bBeta, Kmax, wburn, wsample, stepNo, burnIn,sw,default_number);

