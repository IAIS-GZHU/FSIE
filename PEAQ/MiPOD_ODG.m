clear;clc;
input = 'E:\audio\cover\LJ_1s_2000';
output = 'E:\audio\stego';

capa = [0.2 0.4 0.6 0.8 1.0]
wet = 10^20;
Th = 7;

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
        cover_o = double(Audio);   
        if mod(numel(Audio), 2)==1
           cover = cover_o(1:end-1);
           flag = 1;
        else
           cover = cover_o;
           flag = 0;
        end  

        %% cost
         rho = MiPOD_A(cover,payload);
         index_Low = ((abs(cover)<Th));
         rho(index_Low) = wet;
        %% audio embedding        
        stego = EmbeddingSimulator_Audio(cover, rho, rho, payload*numel(cover));   
        if flag==1
           stego = [stego, Audio(end)];
        end
        stego = int16(stego); 
        audiowrite(out_file_name,stego,fs);                
        ODG(i) = PQevalAudio (in_file_name, out_file_name, fs); 
    end
    ODG_capa(x) = mean(ODG);
end

