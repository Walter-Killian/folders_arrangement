% parameter definition
sw = 0; %if sw = 0, then the model does not use the spatial dimension

lda = 0.999;
eps = 0.01; % à la base c'est 0.01

sigmaU = 3;
sigmaV = 3;
sigmaC = 0.5;

phi = 4;
bAlpha = 1;
bBeta = 1;

alpha = 0.4;  % à la base c'est 0.4             

 Kmax = 1;
 wburn = 5;
 wsample = 10;
 stepNo = 30;
 burnIn = 0;

% loading the inputs
load('C:\Users\killi\Documents\2ème année centrale\SSE\Budapest\nouveau_spatial_optionnel/inputs_2001_exp1.mat', 'trainingdata')
X=trainingdata.shapes;
V=trainingdata.pos;
[N,T] = size(X);
trainingLength = T;  
% loading the lightspeed-master package
addpath(genpath('./lightspeed-master'));

[Zpost Ypost Rpost muCTpost SigmaCTpost runTimes Kmax wburn wsample] = wood_ibp_learning_frontend(X(:,1:trainingLength),V(:,1:trainingLength,:),lda,eps,sigmaU,sigmaV,phi,sigmaC,alpha,bAlpha,bBeta, Kmax, wburn, wsample, stepNo, burnIn,sw);


