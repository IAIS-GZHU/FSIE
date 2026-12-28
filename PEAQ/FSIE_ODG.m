clear;clc;
currdir = pwd;
input = 'E:\audio\cover\LJ_1s_2000';
output = 'E:\audio\stego';

capa = [0.2 0.4 0.6 0.8 1.0]
wet = 10^20;
Th = 7;
En_Th = 0.72;
freqSize = 169;   
deta =  10^-10;
lambda = 10^(-5);

flist = dir([input '\*.wav']);
flen = length(flist);
fprintf('%s%d\n', 'the num of the files: ',flen); 
tic
for x = 1:length(capa) 
    payload = capa(x);
    for i = 1:flen
        fprintf('%d%s\n',i, ['      processing image: ' flist(i).name]);
        if exist(output,'dir'); rmdir(output,'s'); end  
        if ~exist(output,'dir'); mkdir(output); end
        
        in_file_name = [input '\' flist(i).name];
        out_file_name = [output '\' flist(i).name];
        %% audio data reading       
        [Audio,fs] = (audioread(in_file_name,'native'));
          cover = double(Audio);  
        %% entropy cost
         PadSize = floor((freqSize)/2);
         cover_pad = padarray(cover,[PadSize, 0],'symmetric');
         I2C = im2col(cover_pad,[freqSize, 1]); 
         freq_cover = dct(I2C);
         freq_cover = freq_cover.^2;
        %% freqency selection 
         freq_cover_mode = mean(freq_cover,2);
         num = 6;
         perc = 1- sum(freq_cover_mode(2:num-1))/sum(freq_cover_mode(2:end));  

         if perc < En_Th
            freq_cover = freq_cover(2:5, :); 
         else
            freq_cover = freq_cover(end-3:end, :);
         end
         %% FSIE
         expn = 0.5;
         sum_row = sum(freq_cover, 2);
         freq_cover_norm = (freq_cover)./repmat(sum_row, 1, size(freq_cover, 2));  
         Energy = sum(freq_cover_norm.^expn, 1);
        %% distortion cost        
         rho = lambda./(Energy+deta)'; 
         index_Low = ((abs(cover)<Th));
         rho(index_Low) = wet;
        %% audio embedding        
        stego = EmbeddingSimulator_Audio(cover, rho, rho, payload*numel(cover));      
        stego = int16(stego); 
        audiowrite(out_file_name,stego,fs);
        ODG(i) = PQevalAudio (in_file_name, out_file_name, fs); 
    end
    ODG_capa(x) = mean(ODG);
end

