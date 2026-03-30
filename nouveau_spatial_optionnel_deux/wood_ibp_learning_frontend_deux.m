 function [Zpost Ypost Rpost muCTpost SigmaCTpost runTimes Kmax wburn wsample] = ...
    wood_ibp_learning_frontend(X,V,lda,eps,sigmaU,sigmaV,phi,sigmaC,alpha,bAlpha,bBeta, Kmax, wburn, wsample, stepNo, burnIn,sw, default_number, K_a_retrouver, True_ratio_zeros,R )
    % Dependencies: wood_make_gibbs_y_spatial
    %               wood_make_gibbs_z_spatial
    %rng(1);
    initLatentNo = 1; %** 1 latent chunk at the beginning

    %** X is the binary observation matrix, N observed variables (N = 2 shapes), T trials (T = 10)
    [N, T] = size(X);
   
    

    %** Z[N x K]: binary dependency matrix, N observed variables (2 shapes), K latent variables (K chunks)
    %** Y[K x T]: binary latent variable state matrix, K latent variables (chunks), T trials (10)
    %** R[K]: latent variables' bias ~ beta(bAlpha, bBeta)

    Znew = zeros(N, initLatentNo);
    Rnew = betarnd(bAlpha, bBeta, 1, initLatentNo); 
    %Ynew = zeros(initLatentNo, T);
    Ynew = [((rand(initLatentNo, T) < repmat(Rnew', 1, T)) + 0)];
    R_mean = zeros(1,15);
    lenR = zeros(1,stepNo);
    
    Zpost=cell(1,stepNo-burnIn); 
    Ypost=cell(1,stepNo-burnIn);
    Rpost=cell(1,stepNo-burnIn);
    muCTpost=cell(1,stepNo-burnIn);
    SigmaCTpost=cell(1,stepNo-burnIn);
    runTimes = NaN(stepNo, 1);
    K_sample = zeros(stepNo,1);
    Mratio_zeros = zeros(stepNo,1);

    for i = 1:stepNo, 
      tic
      display(i-1);  display(Znew); display(Rnew); %display(Ynew);

        %** with the updated states calculate the state
        % updating Y state matrix: update the states
        Ynew = wood_make_gibbs_y_spatial_deux(Ynew,X,V,Znew,Rnew, ...
          lda, eps, sigmaU, sigmaV, phi, sigmaC,sw,default_number);
        %disp(Ynew)
        %Ynew = [1 1 0 1; 1 1 1 1];

        [Znew Ynew Rnew ] = wood_make_gibbs_z_spatial_deux(Ynew,X,V,Znew,Rnew, ...
            lda, eps, sigmaU, sigmaV, phi, sigmaC, bAlpha, bBeta, alpha, Kmax, wburn, wsample,sw,default_number);
        [nR, nC] = size(Znew);
        lenR(i) = nC;
        K_sample(i) = nC;
        zero_inds = find(Znew==0);
        n_zeros = length(zero_inds);
        ratio_zeros = n_zeros / (nR * nC);
        %disp("Le ratio de zero de la fausse matrice vaut : ")
        %disp(ratio_zeros)
        Mratio_zeros(i) = ratio_zeros;
        for j= 1:length(Rnew)
            R_mean(j) = ((i-1)*R_mean(j) + Rnew(j))/i;
        end
        if (sw ~=0),
        [pi, muCTposti, SigmaCTpostInvi, SigmaCTposti] =  calc_pv_training(X, V, Ynew, Znew, sigmaU, sigmaV, phi, sigmaC, 0, 1);
        end

        if (i>burnIn),         
            Zpost{1,i-burnIn}=Znew;
            Ypost{1,i-burnIn}=Ynew;
            Rpost{1,i-burnIn}=Rnew;
        end
        if (i>burnIn) && (sw~=0),
            muCTpost{1,i-burnIn}=muCTposti;
            SigmaCTpost{1,i-burnIn}=SigmaCTposti;
        end
        time_i=toc
        runTimes(i) = time_i;
    %if (mod(i,5) == 0)
    % subplot(2,4,1)
    % y = K_a_retrouver * ones(size(1:stepNo));
    % plot(1:stepNo, K_sample(1:stepNo))
    % hold on 
    % plot(1:stepNo, y, '--r')
    % hold off 
    % title({"Number of columns" ; "in the estimated Z matrix"})
    % drawnow;
    % 
    % subplot(2,4,2)
    % plot(1:stepNo, Mratio_zeros(1:stepNo) )
    % hold on 
    % plot(1:stepNo, True_ratio_zeros(1:stepNo),'--r')
    % hold off
    % title({"Zeros ratio"; "in the estimated Z matrix"})
    % drawnow;
    %end
    %disp("K_sample(2:i) vaut")
    %disp(K_sample(2:i))

    % subplot(2,4,3)
    % bar(R_mean);
    % hold on
    % plot(1:length(R),R,'r')
    % hold off
    % xlabel('Component index');
    % ylabel('mean value');
    % title({'Mean value of each component'; 'of the estimated R vector'})
    % drawnow;
    % 
    % subplot(2,4,4)
    % bar(Rnew);
    % hold on
    % plot(1:length(R),R,'r')
    % hold off
    % xlabel('Component index');
    % ylabel('Value');
    % title({'Value of each component'; 'of the R vector for the current iteration'});
    % drawnow;
    % 
    % subplot(2,4,5)
    % histogram(lenR);
    % xlabel('Length of the R vector');
    % xlim([1 size(R_mean,2)])
    % ylabel('Number of occurences');
    % title('Distribution of R lengths');
    % drawnow;

    %subplot(2,4,6)
    %imagesc(Znew);
    %colorbar;
    %caxis([0 1]);
    %drawnow;

    %subplot(2,4,7)
    %imagesc(Rnew);
    %colorbar;
    %caxis([0 1]);
    %drawnow;

    % maintenant, je veux afficher pour chaque itérations Z et R et pour
    % toutes les 100/1000 itérations, je veux renvoyer Z qui est la moyenne
    % des 100/1000 dernières itérations avec une colormap et qui rend
    % compte de R 

    end
    %disp('End method 2')
    disp('X equals :'); disp(X);
    disp('Ynew equals :');disp(Ynew);
    disp('Znew equals :');disp(Znew);
    disp("Rnew equals : ");disp(Rnew);
    



