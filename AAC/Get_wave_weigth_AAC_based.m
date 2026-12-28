function [rhoP, rhoM, diff] = Get_wave_weigth_AAC_based(Wave_FilePath, tmp_path)

%% determine the PM based on AAC compression with high bitrate (320k) 
% [Wave_signal,fs,nbits] = audioread(Wave_FilePath);  
% PM = zeros(length(Wave_signal),1);  
bitrate = 400000;  % Specifies "target bitrate (streaming)" mode. (CBR)
                   % <number> is target bitrate in bits per second ranging from 8000 to 400000.
filename1 = [tmp_path '.m4a'];
filename2 = [tmp_path '.wav'];
% AAC encode 
cmd = ['neroAacEnc -cbr ' num2str(bitrate), ' -if  ', Wave_FilePath, ' -of ', filename1 ]; 
system(cmd);
Ori_wav = audioread(Wave_FilePath,'native');

% AAC decode 
cmd = ['neroAacDec ', ' -if  ',  filename1, ' -of ', filename2];
system(cmd);

AAC_wav =  audioread(filename2,'native'); 
diff = double(Ori_wav - AAC_wav);  

rho = abs(1./diff); 
rho(diff==0) = 10;      % Set a bigger cost 
rhoP = rho; rhoP(diff>0) = rhoP(diff>0)*10;
rhoM = rho; rhoM(diff<0) = rhoM(diff<0)*10; 