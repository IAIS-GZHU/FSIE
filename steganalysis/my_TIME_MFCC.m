function my_TIME_MFCC(Audio_path,feature_path)
% Audio_files = getAllFiles(Audio_path);
Audio_files = dir([Audio_path '\*.wav']);

Len = length(Audio_files)
F1 = zeros(Len,585); % 修改隐写分析特征时需修改此处列值
disp('==========  Features_Extraction  =========')
for i=1:Len
    name = [Audio_path '\' Audio_files(i).name]
    F1(i,:) = TIME_MFCC_Based_Features(name);  
%     在此处修改隐写分析特征提取方法，需注意F1矩阵维度的匹配
%     F1(i,:) = Liu_2D_Markov(cover_files{i});
end
disp('end')
F = F1; 
save(feature_path,'F');