function rho = MiPOD_A(cover,rate)
%% embedding change probability calculation
cover_tmp = double(round(cover));
WienerResidual = cover_tmp - wiener2(cover_tmp,[2, 1]);
% º∆À„∑Ω≤Ó
BlockSize = 13;
Degree = BlockSize;
[Variance, Residuals] = Var_1D(WienerResidual, BlockSize, Degree);
% Compute Fisher information and smooth it
FI = 1./Variance.^2;
%        FI = imfilter(FI,fspecial('average',49),'symmetric');

% Ternary embedding change probabilities
beta = TernaryProbs(FI,rate);

%% Simulator Embedding
rho = log(1./beta - 2);