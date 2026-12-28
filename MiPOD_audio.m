clear;clc;
currdir = pwd;
input = [currdir '\cover'];
output = [currdir '\stego'];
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
end

D = sum(cover~=double(stego))
figure
subplot(2,1,1)
plot(cover)
title('Cover Audio')
subplot(2,1,2)
plot(cover-double(stego))
title('Embedding Signal')
