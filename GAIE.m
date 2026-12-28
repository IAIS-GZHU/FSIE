clear;clc;
currdir = pwd;
input = [currdir '\cover'];
output = [currdir '\stego'];
payload = 0.4;
Th = 7;
deta = 0.01;
wet = 10^10;
freqSize = 169;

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
    %% DCT transformation  
       PadSize = floor((freqSize)/2);
       cover_pad = padarray(cover,[PadSize, 0],'symmetric');
       I2C = im2col(cover_pad,[freqSize, 1]); 
       freq_cover = dct(I2C);
       freq_cover = freq_cover.^2;
       freq_cover_mode = mean(freq_cover,2);
       num = 6;
       perc = 100*sum(freq_cover_mode(num:end))/sum(freq_cover_mode(2:end));
          
       if perc>=74
          p2 = 4;
       elseif perc>=71
          p2 = 3;
       elseif perc>=68
          p2 = 2;
       elseif perc>=65
          p2 = 1;
       else
          p2=0;
       end
       
       % ·½°¸2
       p2
       perc
       weight = (1:freqSize).^p2; 
       weight(1) = 0;
       DCT_cover_w = weight * freq_cover;
       rho = (weight(end)*10^6)./(DCT_cover_w+deta)';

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
% subplot(3,1,3)
% specgram(cover,freqSize,fs);
% title(['specgram cover' num2str(fs)])