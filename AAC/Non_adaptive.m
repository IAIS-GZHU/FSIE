function   Non_adaptive(Cover_FilePath,Stego_FilePath, rate)

%% EXAMPLE OF MULTI-LAYERED EMBEDDING - +-1 PAYLOAD LIMITED SENDER
% implemented using syndrome-trellis codes

warning off
[cover,fs] = audioread(Cover_FilePath,'native'); 

h = 10;   % use STCs with constraint_height = 10. Try values between 7 and 12.

n = length(cover);
cover = int32(cover'); 
msg = uint8(rand(1,round(n*rate))); 

costs = zeros(3, n, 'single');   % for each pixel, assign cost of being changed

costs(1,:) =   1; 
costs(3,:) =   1;  

[d stego n_msg_bits l] = stc_pm1_pls_embed(cover, costs, msg, h);
 
audiowrite(Stego_FilePath, int16(stego'), fs)

[stego,fs] = audioread(Stego_FilePath,'native');  


 



