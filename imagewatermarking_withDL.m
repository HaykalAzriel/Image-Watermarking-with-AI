% function hasil=imagewatermarking_withAI(alfa)
% SWT-DCT-SVD-QIM
clear all
%%%%%%%%%%%%%%%
%%%%%Jangan diubah-ubah
%%%%%%%%%%%%%%%
M=16;N=16; %Resolusi watermark
Ldek=3;%Level dekomposisi Wavelet
jenis=2;%jenis QIM 1/2/3
nbit=16;
mode=1;%0 QIM, 1 SS
nb=2;%bit kuantisasi QIM
alfa=1;
balancing=1;%0 dataset no balance, 1 balanced dataset
fitur=0;%0 statistik, 1 dwt, 2 pca, 3 dct, 4 dwt_dct, 5 dwt_dct_svd,6 dwt_dct_qr,7 all
%[1 (swt/dwt on) 1 (dst on) 1 (dct/fft on) 1/2 (svd/qr) 1 (cpt on)];
sub_eksis=[1 1 1 1 1];
sub_eksis=[2 1 0 1 1];%berhasil di semua subband (Ari)
 % sub_eksis=[2 0 1 1 1];%berhasil di semua subband (Haykal)
% sub_eksis=[2 1 0 2 1];%berhasil di semua subband (Rizal)
% sub_eksis=[2 0 1 2 1];%berhasil di semua subband  (Farhan)
% sub_eksis=[1 1 1 2 1];%berhasil di semua subband (Sultan) Grup 3
resolusihost=256;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%BOLEH DIUBAH-UBAH%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
sub=1;%subband
blok=32;
alfass=99;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
L_blok_size=blok^2; % Renamed for clarity to avoid conflict with L_output_bits
folderhost=[pwd '/host_image/'];
folderwatermark=[pwd '/watermark/'];
%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%PREPARATION%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%
%Membaca file citra host 1
x0=imread([folderhost 'airplane.png']);
x0=rgb2gray(x0);
%Resize ukuran citra
x(:,:,1)=double(imresize(x0,[resolusihost resolusihost]));

%Membaca file citra host 2
x0=imread([folderhost 'glass.jpeg']);
x0=rgb2gray(x0);
%Resize ukuran citra
x(:,:,2)=double(imresize(x0,[resolusihost resolusihost]));

%Membaca file citra host 3
x0=imread([folderhost 'forest.jpg']);
x0=rgb2gray(x0);
%Resize ukuran citra
x(:,:,3)=double(imresize(x0,[resolusihost resolusihost]));

%Membaca file citra host 4
x0=imread([folderhost 'cameraman.jpg']);
x0=rgb2gray(x0);
%Resize ukuran citra
x(:,:,4)=double(imresize(x0,[resolusihost resolusihost]));

%Membaca file citra host 5
x0=imread([folderhost 'baboon.png']);
x0=rgb2gray(x0);
%Resize ukuran citra
x(:,:,5)=double(imresize(x0,[resolusihost resolusihost]));

%Membaca file watermark 1
logo=imread([folderwatermark 'ICP.png'],'png');
%Mengubah ukuran watermark
logor=imresize(logo,[size(x,1)/blok size(x,2)/blok]);
%Ubah ke grayscale (Tambahkan pemeriksaan di sini)
if size(logor, 3) == 3 % Jika citra adalah RGB
    logogray=rgb2gray(logor);
else % Jika citra sudah grayscale (atau terindeks yang tidak didukung rgb2gray)
    logogray=logor; % Gunakan langsung
end
%Ubah ke B/W
logobw=~im2bw(logogray,0.0000001);
%Ubah ke 1-D
logobw1d0(:,1)=logobw(:);

%Membaca file watermark 2
logo=imread([folderwatermark 'watermark1.png'],'png');
%Mengubah ukuran watermark
logor=imresize(logo,[size(x,1)/blok size(x,2)/blok]);
%Ubah ke grayscale (Tambahkan pemeriksaan di sini)
if size(logor, 3) == 3 % Jika citra adalah RGB
    logogray=rgb2gray(logor);
else % Jika citra sudah grayscale (atau terindeks yang tidak didukung rgb2gray)
    logogray=logor; % Gunakan langsung
end
%Ubah ke B/W
logobw=~im2bw(logogray,0.0000001);
%Ubah ke 1-D
logobw1d0(:,2)=logobw(:);

%Membaca file watermark 3
logo=imread([folderwatermark 'watermark2.png'],'png');
%Mengubah ukuran watermark
logor=imresize(logo,[size(x,1)/blok size(x,2)/blok]);
%Ubah ke grayscale (Tambahkan pemeriksaan di sini)
if size(logor, 3) == 3 % Jika citra adalah RGB
    logogray=rgb2gray(logor);
else % Jika citra sudah grayscale (atau terindeks yang tidak didukung rgb2gray)
    logogray=logor; % Gunakan langsung
end
%Ubah ke B/W
logobw=~im2bw(logogray,0.0000001);
%Ubah ke 1-D
logobw1d0(:,3)=logobw(:);

%Membaca file watermark 4
logo=imread([folderwatermark 'watermark3.jpg'],'jpg');
%Mengubah ukuran watermark
logor=imresize(logo,[size(x,1)/blok size(x,2)/blok]);
%Ubah ke grayscale (Tambahkan pemeriksaan di sini)
if size(logor, 3) == 3 % Jika citra adalah RGB
    logogray=rgb2gray(logor);
else % Jika citra sudah grayscale (atau terindeks yang tidak didukung rgb2gray)
    logogray=logor; % Gunakan langsung
end
%Ubah ke B/W
logobw=~im2bw(logogray,0.0000001);
%Ubah ke 1-D
logobw1d0(:,4)=logobw(:);


%Membaca file watermark 5
% logo=imread([folderwatermark 'watermark3.jpg'],'jpg');
% %Mengubah ukuran watermark
% logor=imresize(logo,[size(x,1)/blok size(x,2)/blok]);
% %Ubah ke grayscale (Tambahkan pemeriksaan di sini)
% if size(logor, 3) == 3 % Jika citra adalah RGB
%     logogray=rgb2gray(logor);
% else % Jika citra sudah grayscale (atau terindeks yang tidak didukung rgb2gray)
%     logogray=logor; % Gunakan langsung
% end
% %Ubah ke B/W
% logobw=~im2bw(logogray,0.0000001);
% %Ubah ke 1-D
% logobw1d0(:,5)=logobw(:);
%Ubah ke 1-D
logobw1d0(:,5)=randi([0 1],size(logobw(:)));
%%%%%%%%%%%%%%%%%%
%%SERANGAN UTK TRAINING
%%%%%%%%%%%%%%%%%%
jenisserangan=[2 90];
jenisall=[0 0;1 3000;1 6000;1 9000;2 1;2 2;2 3;2 4;2 5;3 8;5 10;5 20;5 30;6 1;6 2;6 3;6 4;6 5;7 1;7 2;7 3;7 4;8 1;8 2;8 3;9 1;9 2;9 3;9 4;10 0;11 0; 13 32;13 64;13 92;13 128;13 192]; %0 no attack, 1 LPF, 2 BPF, dst lihat di alltestbed.m
jenisall=[0 0;1 3000;1 6000;1 9000;2 1;3 8];
jenisall1=[1 0;1 0; 1 0;1 0;2 5;2 10;2 25;2 50;2 75; 2 80;2 90;2 100;3 1;3 2;3 5;3 10;3 15;3 20;3 45;3 90;3 180;3 225;4 1;4 3;4 9;4 13;4 15;4 20;4 100; 4 5;6 90/100;6 110/100;6 150/100;6 50/100;6 75/100;6 25/100;8 1;10 0;11 100;12 3;12 5;13 0;14 0;15 0.8;16 16;17 0.01;18 0.1;20 0.1];
jenisall2=[7 {[4 0.25]};7 {[0.5 4]};7 {[0.25 4]};7 {[4 0.5]};9 {[5 0.25]};9 {[10 0.5]};9 {[5 0.5]};9 {[10 0.25]}] ;

tic
fprintf('Collecting Embedding and Attacking Dataset .......');
ind=1;
Wi=1:5; % Number of watermarks
for k=1:length(Wi)
    x1=x(:,:,k);%Host image k
    logobw1d=logobw1d0(:,k); %Watermark k
    x2=reshape(x1,[size(x,1)*size(x,2),1]);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%EMBEDDING%%%%%%%%%%%%%%
    [xwr,So,U0,U1,V0,V1,pn0,pn1]=embedding_image(x1,x2,logobw1d,alfa,alfass,L_blok_size,sub_eksis,Ldek,sub,nb,jenis, blok,mode);
    
    %%%Calculate Imperceptibility and Payload
    mse=mean(mean((x1-xwr).^2));
    psnr=10*log10(255^2/mse);
    C=1/L_blok_size;
    xwrt(:,:,k)=xwr;
    
    for i=1:size(jenisall1,1)+size(jenisall2,1)
        if i<=size(jenisall1,1)
            attacked_img(ind).img=stirmark_imagebenchmark(xwr,jenisall1(i,:));
            indserangan=jenisall1(i,1);
        else
            Jenisall2=cell2mat(jenisall2(i-size(jenisall1,1),:));
            attacked_img(ind).img=stirmark_imagebenchmark(xwr,[Jenisall2(1,1) {Jenisall2(1,2:3)}]);
            indserangan=Jenisall2(1,1);
        end
        
        % Attack index converted to binary (5 bits for < 32 attacks)
        indb=de2bi(indserangan,5,'left-msb');
        
        wi(ind,1)=Wi(k);
        wd=de2bi(wi(ind,1),3,'left-msb'); % Convert watermark index to binary (3 bits for max 8 watermarks)
        yy=bi2de([indb wd ],'left-msb'); % Combined attack and watermark index
        
        data(ind,:)=[x1(:).' attacked_img(ind).img(:).' xwr(:).' yy];
        ind=ind+1;
    end
end
disp([num2str(toc) ' sec'])

% Determine output bit length for classification
Lb=length(indb)+length(wd); % Total bits for attack + watermark index
L_output_bits=length(yy); % Length of combined target output

% Separate features (X) and target (Y)
X = data(:,1:end-L_output_bits);
% dataY=data(:,end-L_output_bits+1:end); % Not directly used as Y is categorical
Y = categorical(data(:,end-L_output_bits+1:end)); % Ensure target is categorical

% Assign all data to training and testing (as per original script)
X_train = X;
Y_train_orig = Y;
X_test = X; % Testing = Training
Y_test_orig = Y;

% ---
% ## Feature Extraction
% ---
% tic
% fprintf('Extracting Features .........')
% X_train_feats=extract_features(X_train,fitur);
% X_test_feats = extract_features(X_test,fitur);
% disp([num2str(toc) ' sec'])

X_train_feats=X_train;
X_test_feats = X_test;

% Normalization (assuming it's applied after feature extraction)
% If features can be negative or highly varied, consider min-max or z-score
% For CNNs, batch normalization layers handle scaling well.
% X_min = min(X_train_feats(:));
% X_max = max(X_train_feats(:));
% X_train_norm=(X_train_feats - X_min) ./ (X_max - X_min);
% X_test_norm=(X_test_feats - X_min) ./ (X_max - X_min);
% Skipping explicit min-max normalization here, relying on Batch Normalization in CNN.
X_train_norm = X_train_feats;
X_test_norm = X_test_feats;

% ---
% ## Balancing Dataset
% ---
tic
if balancing == 1
    fprintf('Balancing dataset after feature extraction.....')
    % Assuming fast_smote is available and correctly implemented for your data
    % If 'fast_smote' is not defined, this section will cause an error.
    % You might need to provide or implement this function.
    [X_balanced, Y_balanced] = fast_smote(X_train_norm, Y_train_orig, 3);
    % Update training data with balanced set
    X_train_norm = X_balanced;
    Y_train_orig = Y_balanced;
    disp([num2str(toc) ' sec'])
else
    disp('Dataset balancing skipped.')
end

% ---
% ## Build Simple 1D CNN Model (Revised)
% ---
fprintf('Building Simple 1D CNN Model...');
tic
inputSize = size(X_train_norm, 2); % Number of features after extract_features
numClasses = numel(categories(Y_train_orig));

layers = [
    % sequenceInputLayer expects data as [SequenceLength, NumObservations]
    % If your X_train_norm is [NumObservations, NumFeatures], then NumFeatures is the SequenceLength
    sequenceInputLayer(inputSize, 'Name', 'input') % Input layer for 1D sequence data
    
    convolution1dLayer(5, 32, 'Padding', 'same', 'Name', 'conv1') % 1D Convolutional layer
    batchNormalizationLayer('Name', 'bn1')
    reluLayer('Name', 'relu1') % Rectified Linear Unit activation
    
    % Option 1: Use a smaller pooling window or stride if feature_dim is small
    % maxPooling1dLayer(2, 'Stride', 1, 'Name', 'pool1') % Reduced stride to prevent early collapse
    % OR, if sequence is very short, consider removing this pooling layer or using GlobalAvgPooling earlier

    convolution1dLayer(3, 64, 'Padding', 'same', 'Name', 'conv2')
    batchNormalizationLayer('Name', 'bn2')
    reluLayer('Name', 'relu2')
    
    % Global Average Pooling is very robust for varying input sequence lengths
    globalAveragePooling1dLayer('Name', 'global_pool') % Averages across the sequence dimension
    
    fullyConnectedLayer(numClasses, 'Name', 'fc') % Fully connected layer for classification
    softmaxLayer('Name', 'softmax') % Softmax activation for probabilities
    classificationLayer('Name', 'output') % Classification output layer
];

lgraph = layerGraph(layers); % Create the network layer graph

disp([num2str(toc) ' sec'])


% Transpose X_train_norm to [NumFeatures x NumObservations] first.
% Then, convert it into a cell array for sequence-to-one network training.
X_train_for_cnn = num2cell(X_train_norm', 1); 

% Do the same for validation data if it's used directly in training options
X_test_for_cnn = num2cell(X_test_norm', 1);
% ---
% ## Training Options
% ---
options = trainingOptions('adam', ...
    'InitialLearnRate', 0.1, ...
    'MaxEpochs', 30, ...
    'MiniBatchSize', 32, ...
    'Shuffle', 'every-epoch', ...
    'ValidationData', {X_test_for_cnn, Y_test_orig}, ... % Use the cell array here
    'ValidationFrequency', 30, ...
    'Verbose', true, ...
    'Plots', 'training-progress', ...
    'ExecutionEnvironment', 'auto');

% ---
% ## Train 1D CNN Model
% ---
fprintf('Training 1D CNN Model...');
tic

% Train the network with the cell array
simple_cnn_model = trainNetwork(X_train_for_cnn, Y_train_orig, lgraph, options);
disp([num2str(toc) ' sec'])

% ---
% ## Evaluate 1D CNN Model (Training Accuracy)
% ---
fprintf('Evaluating 1D CNN Model on training data...\n');
Y_pred_train = classify(simple_cnn_model, X_train_for_cnn);
accuracy_train_cnn = sum(Y_pred_train == Y_train_orig) / numel(Y_train_orig) * 100;
fprintf('Training Accuracy (1D CNN): %.2f%%\n', accuracy_train_cnn);

% [Y_pred_train, scores_train] = classify(simple_cnn_model, X_train_norm');
% accuracy_train_cnn = sum(Y_pred_train == Y_train_orig) / numel(Y_train_orig) * 100;
% fprintf('Training Accuracy (1D CNN): %.2f%%\n', accuracy_train_cnn);

% ---
% ## Testing with New Data
% ---
% Save the trained model and relevant data
save('watermarking_cnn_model_results.mat', 'indb', 'wd', 'Lb', 'x', 'xwrt', 'fitur', 'Wi', 'simple_cnn_model', 'accuracy_train_cnn');

fprintf('Performing Testing/Validation of Model with New Attack Data ......');
jenistest1=[2 8;2 20;2 30;2 60; 2 80;2 95;2 99;3 4;3 7;3 13;3 17;3 30;3 40;3 95;3 145;3 220;4 2;4 5;4 10;4 14;4 18;4 25;4 80; 4 6;6 95/100;6 111/100;6 155/100;6 55/100;6 80/100;6 30/100;8 2;10 0;11 99;12 5;13 0;14 0;15 0.7;16 24;17 0.02;18 0.2;20 0.09];
jenistest2=[7 {[2 0.5]};7 {[3 1/3]};9 {[3 0.5]};9 {[5 0.2]}] ;
ind=1;
Wuji=1:5;
tic % Start timer for testing phase

for k=1:length(Wuji)
    induji=k;
    x1=x(:,:,induji);
    xwru=xwrt(:,:,induji);
    for i=1:size(jenistest1,1)+size(jenistest2,1)
        if i<=size(jenistest1,1)
            attacked_img_test_data=stirmark_imagebenchmark(xwru,jenistest1(i,:)); % Renamed for clarity
            indserangan_test=jenistest1(i,1);
        else
            Jenistest2=cell2mat(jenistest2(i-size(jenistest1,1),:));
            attacked_img_test_data=stirmark_imagebenchmark(xwru,[Jenistest2(1,1) {Jenistest2(1,2:3)}]); % Renamed for clarity
            indserangan_test=Jenistest2(1,1);
        end
        
        % Data preparation for testing
        current_test_data=[x1(:).' attacked_img_test_data(:).' xwru(:).'];
        % current_test_feats = extract_features(current_test_data,fitur);
        current_test_feats=current_test_data;
                current_test_feats_for_cnn = num2cell(current_test_feats', 1); 
        
        Y_pred_cnn_test_categorical = classify(simple_cnn_model, current_test_feats_for_cnn);
        Y_pred_cnn_test = str2double(char(Y_pred_cnn_test_categorical));

        wi_test = Wi(induji);
        wd_test = de2bi(wi_test,3,'left-msb');
        indb_test = de2bi(indserangan_test,5,'left-msb');
        ground_truth_yy = bi2de([indb_test wd_test],'left-msb');
        
        % Convert ground truth to binary components
        biner_ori=de2bi(ground_truth_yy,Lb,'left-msb');
        attack_ori=bi2de(biner_ori(1:length(indb)),length(indb),'left-msb');
        w_ori=bi2de(biner_ori(length(indb)+1:end),length(wd),'left-msb');
        
        % Reshape test features for 1D CNN input and predict
        % Transpose current_test_feats to [feature_dim, 1] for a single observation
        % Y_pred_cnn_test_categorical = classify(simple_cnn_model, current_test_feats');
        % Y_pred_cnn_test = str2double(char(Y_pred_cnn_test_categorical));
        
        % Store overall prediction accuracy
        cnn_overall_acc(ind,1) = double(ground_truth_yy == Y_pred_cnn_test);
        
        % Convert CNN prediction to binary components for attack and watermark accuracy
        biner_cnn=de2bi(double(Y_pred_cnn_test),Lb,'left-msb');
        attack_cnn=bi2de(biner_cnn(1:length(indb)),length(indb),'left-msb');
        w_cnn=bi2de(biner_cnn(length(indb)+1:end),length(wd),'left-msb');
        
        % Store attack and watermark detection accuracy
        acc_a_cnn(ind,1) = double(attack_cnn == attack_ori);
        acc_w_cnn(ind,1) = double(w_cnn == w_ori);
        ind=ind+1;
    end
end
disp([num2str(toc) ' sec'])

% Calculate final metrics for 1D CNN
acc_cnn_test_overall = mean(cnn_overall_acc)*100;
tacc_a_cnn = mean(acc_a_cnn)*100;
tacc_w_cnn = mean(acc_w_cnn)*100;

% ---
% ## Display Results
% ---
disp('Performance Comparison of Models:');
results = table(...
    accuracy_train_cnn, ...
    acc_cnn_test_overall, ...
    tacc_a_cnn, ...
    tacc_w_cnn, ...
    'VariableNames', {'Training_Accuracy', 'Test_Overall_Accuracy','Test_Attack_Accuracy','Test_Watermark_Accuracy'}, ...
    'RowNames', {'1D_CNN'});
disp(results);

return