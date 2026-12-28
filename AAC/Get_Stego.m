function Get_Stego(Cover_Path,Stego_Path,rate)

if rate <0 | rate >1 
    return;
end

Files = dir([Cover_Path '\*.wav']);
% for i=1
for i=1: length(Files)
    disp(i)
    Cover_FilePath = [Cover_Path '\' Files(i).name]; 
    Stego_FilePath = [Stego_Path '\' Files(i).name];  
    STC_PM1_Embedding(Cover_FilePath,Stego_FilePath,rate);
 
end
