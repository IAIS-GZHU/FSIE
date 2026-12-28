function NeroAAEnc(Wave_path, AAC_path,bitrate)
% utilize neroAacDec.exe to encode WAV files to M4a format 
% input: Wave_path ,  AAC_path 

% Num of files to convert
fNum = length(dir([Wave_path '\*.wav']));

%% 
for fIndex = 1:fNum
    file_wav = [Wave_path '\',num2str(fIndex,'%d'),'.wav'];
    file_m4a = [AAC_path '\',num2str(fIndex,'%d'),'.m4a']; 
    % typical bitrate 32,000, 64,000, 96,000 128,000 
    
    cmd = ['neroAacEnc -cbr ' num2str(bitrate), ' -if  ', file_wav, ' -of ', file_m4a];
    system(cmd);
    disp(fIndex)
end   
 