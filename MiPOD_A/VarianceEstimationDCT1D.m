% Estimation of variance of pixels based on a 2D-DCT (trigonometric polynomial) model
% See Ref. [1] for details
function [EstimatedVariance, Residuals] = VarianceEstimationDCT1D(Image, BlockSize, Degree)
% verifying the integrity of input arguments 
if ~mod(BlockSize,2) 
    error('The block dimensions should be odd!!'); 
end
if (Degree > BlockSize)
    error('Number of basis vectors exceeds block dimension!!'); 
end

% number of parameters per block
q = Degree*(Degree+1)/2;

% Build G matirx
BaseMat = zeros(BlockSize);
BaseMat(1,1) = 1;
G = zeros(BlockSize^2,q);
k = 1;
for xShift = 1 : Degree
    for yShift = 1 : (Degree - xShift + 1)
        weq = circshift(BaseMat,[xShift-1 yShift-1]);
        G(:,k) = reshape(idct2(weq),BlockSize^2,1);
        k=k+1;
    end
end

% Estimate the variance
PadSize = floor((BlockSize^2)/2);
t = padarray(Image,[PadSize, 0],'symmetric');
I2C = im2col(t,[BlockSize^2, 1]);  %81*262144
PGorth = eye(BlockSize^2) - (G*((G'*G)\G'));  %81*81
Residuals = PGorth * I2C; % 81*262144
EstimatedVariance = reshape(sum((Residuals).^2)/(BlockSize^2 - q),size(Image));
end

