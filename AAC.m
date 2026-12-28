clear;clc;
currdir = pwd;
input = [currdir '\cover'];
output = [currdir '\stego'];
Tmp = [currdir '\tmp'];
payload = 0.4;
wet = 10^20;
Th = 7;

flist = dir([input '\*.wav']);
flen = length(flist);
fprintf('%s%d\n', 'the num of the files: ',flen); 
tic
for i = 1
    fprintf('%d%s\n',i, ['      processing image: ' flist(i).name]);
    in_file_name = [input '\' flist(i).name];
    out_file_name = [output '\' flist(i).name];
    Tmp_name = [Tmp '\' flist(i).name(1:end-4)];
    
    %% audio data reading       
    [Audio,fs] = (audioread(in_file_name,'native'));
    cover = double(Audio);         
    [rhoP, rhoM, diff] = Get_wave_weigth_AAC_based(in_file_name, Tmp_name); 
    
    index_Low = ((abs(cover)<Th));
    rhoP(index_Low) = wet;
    rhoM(index_Low) = wet;
    %% audio embedding        
    stego = EmbeddingSimulator_Audio(cover, rhoP, rhoM, payload*numel(cover));    
    stego = int16(stego); 
    audiowrite(out_file_name,stego,fs);                
end

D = sum(cover~=double(stego))
figure
subplot(2,1,1)
plot(cover)
title('Cover Audio')
subplot(2,1,2)
plot(cover-double(stego))
title('Embedding Signal')
