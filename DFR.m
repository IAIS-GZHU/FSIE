clear;clc;
currdir = pwd;
input = [currdir '\cover'];
output = [currdir '\stego'];
payload = 0.4;
wet = 10^20;
Th = 7;
hpdf = 1/6*[-1,4,-6,4,-1];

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
    cover = double(Audio);         
    residual = conv(cover,hpdf, 'same');  % DFR_res
    % res = abs(residual)+abs(cover); % Orignal DFR
    rho = zeros(length(cover),1);
    for j=1:length(cover)
       if residual(j)~=0
           rho(j) = 1/abs(residual(j));
       else
           rho(j) = 10;
       end
    end
       
    index_Low = ((abs(cover)<Th));
    rho(index_Low) = wet;
    %% audio embedding        
    stego = EmbeddingSimulator_Audio(cover, rho, rho, payload*numel(cover));      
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
