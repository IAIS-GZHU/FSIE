function [Variance, Residuals] = Var_1D (WienerResidual, BlockSize, Degree)
[Variance, Residuals] = VarianceEstimationDCT1D(WienerResidual, BlockSize, Degree);
Variance(Variance(:)<0.01) = 0.01;
end
