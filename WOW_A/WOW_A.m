function [rho] = WOW_A(cover)
%% Get 2D wavelet filters - Daubechies 8
% 1D high pass decomposition filter
F = [-0.0544158422, 0.3128715909, -0.6756307363, 0.5853546837, 0.0158291053, -0.2840155430, -0.0004724846, 0.1287474266, 0.0173693010, -0.0440882539, ...
        -0.0139810279, 0.0087460940, 0.0048703530, -0.0003917404, -0.0006754494, -0.0001174768];
%% Get embedding costs
% inicialization
cover = double(cover);
wetCost = 10^10;
sizeCover = size(cover);

% add padding
padSize = max(size(F)');
coverPadded = padarray(cover, [padSize 0], 'symmetric');

% compute directional residual and suitability \xi for each filter

% compute residual
R = conv(coverPadded, F, 'same'); 
% compute suitability
xi = conv(abs(R), rot90(abs(F), 2), 'same');
% correct the suitability shift if filter size is even 滤波器的大小为偶数
% 这个设计是由滤波器的size问题带来的，因为偶数的滤波器模板，确定不了中心点
if mod(size(F, 1), 2) == 0, xi = circshift(xi, [1, 0]); end; 
if mod(size(F, 2), 2) == 0, xi = circshift(xi, [0, 1]); end;
% remove padding
xi = xi(((size(xi, 1)-sizeCover(1))/2)+1:end-((size(xi, 1)-sizeCover(1))/2), ((size(xi, 2)-sizeCover(2))/2)+1:end-((size(xi, 2)-sizeCover(2))/2));
rho = xi.^(-1);

% adjust embedding costs
rho(rho > wetCost) = wetCost; % threshold on the costs
rho(isnan(rho)) = wetCost; % if all xi{} are zero threshold the cost

