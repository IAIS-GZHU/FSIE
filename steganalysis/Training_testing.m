function [error, std] = Training_testing(fileSetN,fileSetP,feaName)
% feaName is set null ('') as default. 
% example: [error, std] = Training_testing('cover.mat','stego.mat','')
%% ensembleTrnTst_demo
fprintf('%s - %s\n',fullfile(fileSetN, feaName),fullfile(fileSetP, feaName));
fileSetN = {fullfile(fileSetN, feaName)};
fileSetP = {fullfile(fileSetP, feaName)}; 
% load('randp.mat');

errors = zeros(1,10);
for k = 1:10
    settings.mode = 3;
    settings.trnRate = 0.5;
    settings.isShuffle = false;
    settings.verbose = 3;
    settings.saveModel = false;
    settings.saveResult = false;
    % settings.randomPerm = randp(:,k);      
    errors = ensembleTrnTst(fileSetN,fileSetP,settings);
end
error = mean(errors);
std = std(errors);

