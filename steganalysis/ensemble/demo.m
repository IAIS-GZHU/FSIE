%%
clear
times = 3;
fileSet1 = {['E:\实验\Combine_Time_and_Frequency\Code\save\OurF_SRM_MFCC_c.mat']}; %正样本特征文件的路径
fileSet2 = {['E:\实验\Combine_Time_and_Frequency\Code\save\OurF_SRM_MFCC_s.mat']}; %负样本特征文件的路径
fileSet2 = repmat(fileSet2,1,times);
fileSet1 = repmat(fileSet1,size(fileSet2,1),1);
        
settings.mode = 3;
settings.trnRate = 0.5;
settings.isShuffle = true;
settings.verbose = 3;
settings.saveModel = false;
settings.saveResult = false;

ensembleTrnTst(fileSet1,fileSet2,settings);
        