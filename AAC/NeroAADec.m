function  NeroAADec(AAC_path,Wave_path)
% utilize neroAacDec.exe to decode M4a format files to  WAV
% input:  AAC_path ,  Wave_path 

% Num of files to convert
fNum = length(dir([AAC_path '\*.m4a']));

%%
for fIndex = 1:fNum
    file_wav = [Wave_path '\',num2str(fIndex,'%d'),'.wav'];
    file_m4a = [AAC_path '\', num2str(fIndex,'%d'),'.m4a']; 
    
    % call neroAacEnc.exe to encode wav, 
    cmd = ['neroAacDec ', ' -if  ', file_m4a, ' -of ', file_wav];
     system(cmd);
    
     disp(fIndex)    
end   
 
