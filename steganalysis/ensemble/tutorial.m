% function tutorial()
% -------------------------------------------------------------------------
% Ensemble Classification | June 2013 | version 2.0 | TUTORIAL
% -------------------------------------------------------------------------
% Copyright (c) 2013 DDE Lab, Binghamton University, NY.
% All Rights Reserved.
% -------------------------------------------------------------------------
% Contact: jan@kodovsky.com | fridrich@binghamton.edu | June 2013
%          http://dde.binghamton.edu/download/ensemble
% -------------------------------------------------------------------------

% Short tutorial for the ensemble classifier (ver 2.0) developed for
% steganalysis in digital images.

% Load prepared cover/stego features. These features correspond to CC-PEV
% features extracted from nsF5 steganography at payload 0.2 bpac. Used JPEG
% quality factor = 75.
clear
cover = load('data\O.mat');
stego = load('data\P.mat');

% Restriction only to images that have both cover and stego features (only
% those will be considered)
% names = intersect(cover.names,stego.names);
% names = sort(names);

% Prepare cover features C
% cover_names = cover.names(ismember(cover.names,names));
% [cover_names,ix] = sort(cover_names);
% C = cover.F(ismember(cover.names,names),:);
% C = C(ix,:);

% Prepare stego features S
% stego_names = stego.names(ismember(stego.names,names));
% [stego_names,ix] = sort(stego_names);
% S = stego.F(ismember(stego.names,names),:);
% S = S(ix,:);

% At this point, we have the cover features C and the corresponding
% stego features S. They are correctly synchronized, i.e., the i-th row of
% the  stego matrix S comes from the stego image that was created from the
% cover image with features in the i-th row of the cover matrix C.

% Now we can prepare a training set and a testing set. 

% PRNG initialization with seed 1
RandStream.setGlobalStream(RandStream('mt19937ar','Seed',1));

% Division into training/testing set (half/half & preserving pairs)
random_permutation = randperm(size(cover.F,1));
training_set = random_permutation(1:round(size(cover.F,1)/2));
testing_set = random_permutation(round(size(cover.F,1)/2)+1:end);
% training_set = random_permutation(1:end-1);
% testing_set = random_permutation(end:end);
% training_names = names(training_set);
% testing_names = names(testing_set);

% Prepare training features
TRN_cover = cover.F(training_set,:);
TRN_stego = stego.F(training_set,:);

% Prepare testing features
TST_cover = cover.F(testing_set,:);
TST_stego = stego.F(testing_set,:);

clear cover stego

% Train ensemble with all settings default - automatic search for the
% optimal subspace dimensionality (d_sub), automatic stopping criterion for
% the number of base learners (L), both PRNG seeds (for subspaces and
% bootstrap samples) are initialized randomly.
[trained_ensemble,results] = ensemble_training_1(TRN_cover,TRN_stego);
% save(['model_' name '.mat'],'trained_ensemble','results');

% Testing phase - we can conveniently test on cover and stego features
% separately
test_results_cover = ensemble_testing(TST_cover,trained_ensemble);
% save(['results\average.mat'],'test_results_cover');   
test_results_stego = ensemble_testing(TST_stego,trained_ensemble);
% save(['results\stego_256block_20embedrate_g_all.mat'],'test_results_stego');

% Predictions: -1 stands for cover, +1 for stego
false_alarms = sum(test_results_cover.predictions~=-1);
missed_detections = sum(test_results_stego.predictions~=+1);
% num_testing_samples = size(TST_cover,1)+size(TST_stego,1);
% testing_error = (false_alarms + missed_detections)/num_testing_samples;
fprintf('error on Original: %.4f, error on Process: %.4f\n',false_alarms/size(TST_cover,1),missed_detections/size(TST_stego,1));


