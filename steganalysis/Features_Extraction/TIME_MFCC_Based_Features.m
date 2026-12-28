function FQ= TIME_MFCC_Based_Features(Wave_FilePath)

%% Input:  the file path for audio (in wave form) 
%% Output: the time based features Q(169-D), the MFCC based features F(416-D), and their combined version FQ (585-D =416+169)

%% Read the WAV file without filtering 
warning off
% [samples,sr,nbits] = wavread(Wave_FilePath,'native'); 
[samples,sr] = audioread(Wave_FilePath,'native');
samples = double(samples); 
maxfreq = sr/2;  

%% Spatial Features   
Q = Get_2D_Markov_Symmetry(samples,6);  
Q = Q(:); 

   
%% Frequency Features after filtering with [1 -2 1]
Hi_D = {[1 -2 1]}; 
s = conv(double(samples),cell2mat(Hi_D),'same'); 
minfreq = 0; 
F1 = Get_melfcc_features(s, sr, minfreq, maxfreq); 
minfreq = 0.25*maxfreq; 
F2 = Get_melfcc_features(s, sr, minfreq, maxfreq); 
minfreq = 0.5*maxfreq; 
F3 = Get_melfcc_features(s, sr, minfreq, maxfreq); 
minfreq = 0.75*maxfreq; 
F4 = Get_melfcc_features(s, sr, minfreq, maxfreq); 

%% Feature Combination 
F = [F1; F2; F3; F4]; 
FQ = [F; Q];
% fprintf('size of F:%d %d\n', size(F, 1), size(F, 2));
% fprintf('size of Q:%d %d\n', size(Q, 1), size(Q, 2));
% fprintf('size of FQ:%d %d\n', size(FQ, 1), size(FQ, 2));

function  condition_f= Get_2D_Markov_Symmetry(Y,L)
Y(Y>L) = L;
Y(Y<-L) = -L; 
length_Y = size(Y,1);
   
diff1 = Y(1:length_Y-3);
diff2 = Y(2:length_Y-2);
condition_f = zeros(L*2+1,L*2+1);
   
   for i = -L:L       
       inx1 = find(diff1(:) == i);       
       for j = -L:L           
           inx2 = find(diff2(inx1) == j);
           if length(inx1) > 0
               condition_f(i+L+1,j+L+1)= length(inx2)/length(inx1);
           else
               condition_f(i+L+1,j+L+1)= 0;
           end
       end       
   end


function F1 = Get_melfcc_features(samples, sr, minfreq, maxfreq)
%% Get melffcc Features
mfccs = melfcc(samples, sr, 'numcep', 13, 'minfreq',  minfreq, 'maxfreq', maxfreq, 'nbands', 40); 
mfcc1 = mfccs';
inx = find(isnan(mfcc1)==1);
mfcc1(inx) = 0;
Mean_mfcc1 = mean(mfcc1); 
Std_mfcc1 = std(mfcc1); 
COVMFCC1 = cov(mfcc1); 
temp1 = COVMFCC1(triu(true(size(COVMFCC1)))); 
F1 = [Mean_mfcc1(:); temp1(:)]; 

