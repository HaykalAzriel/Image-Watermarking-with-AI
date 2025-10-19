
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
fitur=7;%0 statistik, 1 dwt, 2 pca, 3 dct, 4 dwt_dct, 5 dwt_dct_svd,6 dwt_dct_qr,7 all
%[1 (swt/dwt on) 1 (dst on) 1 (dct/fft on) 1/2 (svd/qr) 1 (cpt on)];
sub_eksis=[1 1 1 1 1];

% sub_eksis=[2 1 0 1 1];%berhasil di semua subband (Ari)
% sub_eksis=[2 0 1 1 1];%berhasil di semua subband (Haykal)
 sub_eksis=[2 1 0 2 1];%berhasil di semua subband (Rizal)
% sub_eksis=[2 0 1 2 1];%berhasil di semua subband  (Farhan)




% sub_eksis=[1 0 0 1 0];
resolusihost=256;

% jenis=0;%0 SS biasa, 1 Multibit SS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%BOLEH DIUBAH-UBAH%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
sub=1;%subband
blok=16;
alfass=15;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

L=blok^2;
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

% %Membaca file citra host 2
% x0=imread([folderhost 'glass.jpeg']);
% x0=rgb2gray(x0);
% %Resize ukuran citra
% x(:,:,2)=double(imresize(x0,[resolusihost resolusihost]));
% 
% %Membaca file citra host 3
% x0=imread([folderhost 'forest.jpg']);
% x0=rgb2gray(x0);
% %Resize ukuran citra
% x(:,:,3)=double(imresize(x0,[resolusihost resolusihost]));
% 
% %Membaca file citra host 4
% x0=imread([folderhost 'cameraman.jpg']);
% x0=rgb2gray(x0);
% %Resize ukuran citra
% x(:,:,4)=double(imresize(x0,[resolusihost resolusihost]));
% 
% %Membaca file citra host 5
% x0=imread([folderhost 'Baboon.png']);
% x0=rgb2gray(x0);
% %Resize ukuran citra
% x(:,:,5)=double(imresize(x0,[resolusihost resolusihost]));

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
logobw1d0(:,5)=logobw(:);

%Membaca file watermark 4

%Ubah ke 1-D
logobw1d0(:,4)=randi([0 1],size(logobw(:)));


% logobw1d0(:,1)=randi([0 1],size(logobw(:)));
% logobw1d0(:,2)=randi([0 1],size(logobw(:)));
% logobw1d0(:,3)=randi([0 1],size(logobw(:)));



%%%%%%%%%%%%%%%%%%
%%SERANGAN UTK TRAINING
%%%%%%%%%%%%%%%%%%
jenisserangan=[2 90];
jenisall=[0 0;1 3000;1 6000;1 9000;2 1;2 2;2 3;2 4;2 5;3 8;5 10;5 20;5 30;6 1;6 2;6 3;6 4;6 5;7 1;7 2;7 3;7 4;8 1;8 2;8 3;9 1;9 2;9 3;9 4;10 0;11 0; 13 32;13 64;13 92;13 128;13 192]; %0 no attack, 1 LPF, 2 BPF, dst lihat di alltestbed.m
jenisall=[0 0;1 3000;1 6000;1 9000;2 1;3 8];

jenisall1=[1 0;1 0; 1 0;1 0;2 5;2 10;2 25;2 50;2 75; 2 80;2 90;2 100;3 1;3 2;3 5;3 10;3 15;3 20;3 45;3 90;3 180;3 225;4 1;4 3;4 9;4 13;4 15;4 20;4 100; 4 5;6 90/100;6 110/100;6 150/100;6 50/100;6 75/100;6 25/100;8 1;10 0;11 100;12 3;12 5;13 0;14 0;15 0.8;16 16;17 0.01;18 0.1;20 0.1];
% jenisall1=[1 0;1 0;1 0;1 0;1 0;1 0;1 0;2 5;2 10;2 25;2 50;2 75; 2 80;2 90;2 100;3 1;3 2;3 5;3 10;3 15;3 20];
jenisall2=[7 {[4 0.25]};7 {[0.5 4]};7 {[0.25 4]};7 {[4 0.5]};9 {[5 0.25]};9 {[10 0.5]};9 {[5 0.5]};9 {[10 0.25]}] ;

% jenisall1=[2 5;2 10;2 25;2 50;2 75; 2 80;2 90;2 100;3 1;3 2;3 5;3 10;3 15;3 20];
% jenisall2=[7 {[4 0.25]};7 {[0.5 4]};7 {[0.25 4]};7 {[4 0.5]};9 {[5 0.25]};9 {[10 0.5]};9 {[5 0.5]};9 {[10 0.25]}] ;
tic
fprintf('Mengumpulkan dataset Embedding dan Attacking .......')
ind=1;
Wi=1:1; %Jumlah watermarknya
for k=1:length(Wi)

    x1=x(:,:,k);%Host ke-k
    logobw1d=logobw1d0(:,k); %Watermark ke-k

    x2=reshape(x1,[size(x,1)*size(x,2),1]);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%EMBEDDING%%%%%%%%%%%%%%
    [xwr,So,U0,U1,V0,V1,pn0,pn1]=embedding_image(x1,x2,logobw1d,alfa,alfass,L,sub_eksis,Ldek,sub,nb,jenis, blok,mode);

    %%%Menghitung Imperseptiblity dan Payload
    mse=mean(mean((x1-xwr).^2));
    psnr=10*log10(255^2/mse);
    C=1/L;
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
        % s=reshape(attacked_img(i).img(:),[size(xwr,1) size(xwr,2)]);

        %Selisih antara attacked dengan watermarked 1D
        diff1D(ind,:)=attacked_img(ind).img(:)-xwr(:);%ini bisa diedit
        % wt(i).data=extraction_image(attacked_img(i).img,logobw1d,L,alfa,alfass,sub_eksis,Ldek,sub,blok,nb,jenis,mode,So,U0,U1,V0,V1,pn0,pn1);

        % ber(i)=mean(mean(abs(wt(i).data-double(logobw1d))));

        %Indeks serangan diubah ke biner sesuai jumlah serangan, karena jumlah
        %serangan < 32 serangan, maka dibuat 5 bit
        indb=de2bi(indserangan,5,'left-msb');
        %
        % yy=bi2de([indb logobw1d'],'left-msb');%<--- ini salah, watermark tdk diambil dari semua bit
        wi(ind,1)=Wi(k);
        wd=de2bi(wi(ind,1),3,'left-msb'); %konversi ke biner dari indeks watermark, asumsi ada maksimal 2^3 watermark atau 8 watermark berbeda

        yy=bi2de([indb wd ],'left-msb');
        % yyb=[indb wd];
        % data(ind,:)=[x1(:).' diff1D(ind,:) yy];%alt 1
        data(ind,:)=[x1(:).' attacked_img(ind).img(:).' xwr(:).' yy];%alt 1

        % data(i,:)=[x1(:).' diff1D(i,:) indserangan logobw1d'];%alt 1
        % data(i,:)=[diff1D(i,:)  logobw1d indserangan];%alt 2
        % data(i,:)=[diff1D(i,:)  logobw1d indserangan];%alt 2
        ind=ind+1;
        % end
    end
end
disp([num2str(toc) ' dt'] )
L=length(logobw1d);L=0;
Lb=length(indb)+length(wd);
L=length(yy);%Panjang bit output adalah panjang bit indeks serangan+watermark
% Pisahkan fitur (X) dan target (Y)
X = data(:,1:end-L);
dataY=data(:,end-L+1:end);
Y = categorical(data(:,end-L+1:end)); % Pastikan target dalam bentuk categorical


% Langsung assign semua data ke training dan testing
X_train = X;
Y_train_orig = Y;
X_test = X; % Testing = Training
Y_test_orig = Y;



% Modifikasi bagian ekstraksi ciri untuk X_train dan X_test
% host_size = resolusihost; % Ukuran gambar host
tic
fprintf('Ekstraksi Ciri .........')
% fitur=1;
 X_train_feats=extract_features(X_train,fitur);
   X_test_feats = extract_features(X_test,fitur);

disp([num2str(toc) ' dt'] )

X_min = min(X_train(:));
X_max = max(X_train(:));
X_train_norm=X_train_feats;
X_test_norm=X_test_feats;

% =========================
% *Balancing Dataset*
% =========================
tic
if balancing == 1
    fprintf('Balancing dataset setelah ekstraksi ciri.....')
    % Gunakan                                                                                                                                                                                                                                                                   pada fitur yang sudah diekstraksi
    [X_balanced, Y_balanced] = fast_smote(X_train_norm, Y_train_orig, 3);

    % Update data training
    X_train_norm = X_balanced;
    Y_train_orig = Y_balanced;
disp([num2str(toc) ' dt'] )

    % Catatan: Data test tidak di-balance untuk evaluasi yang valid
end
% =========================
% *3. Training Model*
% =========================
tic
% 3.1 K-Nearest Neighbors (KNN)
fprintf('Training KNN...');
knn_model = fitcknn(X_train_norm, Y_train_orig, ...
    'NumNeighbors', 1, ...
    'Distance', 'euclidean', ...
    'Standardize', true);
disp([num2str(toc) ' dt'] )

% 3.2 Decision Tree
tic
fprintf('Training Decision Tree...');
tree_model = fitctree(X_train_norm, Y_train_orig, ...
    'MaxNumSplits', 100, ...
    'MinLeafSize', 1, ...
    'SplitCriterion', 'gdi');
 disp([num2str(toc) ' dt'] )

% 3.3 Random Forest
tic
fprintf('Training Random Forest...');
rf_model = TreeBagger(100, X_train_norm, Y_train_orig, ...
    'Method', 'classification', ...
    'OOBPrediction', 'on', ...
    'MinLeafSize', 5);
disp([num2str(toc) ' dt'] )

% 3.4 Support Vector Machine (SVM)
tic
fprintf('Training SVM...');
svm_model = fitcecoc(X_train_norm, Y_train_orig, ...
    'Learners', templateSVM('KernelFunction', 'rbf', 'Standardize', true), ...
    'Coding', 'onevsone');
disp([num2str(toc) ' dt'] )

% try
% Kernel linear lebih hemat memori
% svm_model = fitcecoc(X_train_norm, Y_train_orig, ...
%     'Learners', templateSVM('KernelFunction', 'linear', 'IterationLimit', 1000), ...
%     'Coding', 'onevsone', ...
%     'Options', statset('UseParallel',true)); % Aktifkan paralel

% catch ME
%     warning('Gagal train SVM: %s', ME.message);
%
%     % Fallback ke model lebih sederhana
%     svm_model = fitcecoc(X_train_norm, Y_train_orig, ...
%         'Learners', templateLinear(), ...
%         'Coding', 'onevsone');
% end
% =========================
% *4. Evaluasi Model*
% =========================

% Fungsi evaluasi untuk model tradisional
evaluate_model = @(model, X, Y) sum(predict(model, X) == Y) / length(Y) * 100;

% 4.1 Evaluasi KNN
acc_knn_train = evaluate_model(knn_model, X_train_norm, Y_train_orig);
acc_knn_test = evaluate_model(knn_model, X_test_norm, Y_test_orig);

% 4.2 Evaluasi Decision Tree
acc_tree_train = evaluate_model(tree_model, X_train_norm, Y_train_orig);
acc_tree_test = evaluate_model(tree_model, X_test_norm, Y_test_orig);

% 4.3 Evaluasi Random Forest
[Y_pred_rf, ~] = predict(rf_model, X_test_norm);
acc_rf_train = evaluate_model(rf_model, X_train_norm, Y_train_orig);
acc_rf_test = sum(categorical(Y_pred_rf) == Y_test_orig) / length(Y_test_orig) * 100;

% 4.4 Evaluasi SVM
acc_svm_train = evaluate_model(svm_model, X_train_norm, Y_train_orig);
acc_svm_test = evaluate_model(svm_model, X_test_norm, Y_test_orig);


% =========================
% *5. Testing dengan Data Baru*
% =========================
% Testing
% jenistest=[2 5];

save data indb wd Lb x xwrt fitur Wi knn_model tree_model rf_model svm_model acc_knn_train acc_tree_train acc_rf_train acc_svm_train

% clear all
% load data

fprintf('Melakukan Testing/Pengujian Model dengan Data Serangan Baru ......');
jenistest1=[2 8;2 20;2 30;2 60; 2 80;2 95;2 99;3 4;3 7;3 13;3 17;3 30;3 40;3 95;3 145;3 220;4 2;4 5;4 10;4 14;4 18;4 25;4 80; 4 6;6 95/100;6 111/100;6 155/100;6 55/100;6 80/100;6 30/100;8 2;10 0;11 99;12 5;13 0;14 0;15 0.7;16 24;17 0.02;18 0.2;20 0.09];
jenistest2=[7 {[2 0.5]};7 {[3 1/3]};9 {[3 0.5]};9 {[5 0.2]}] ;

ind=1;
Wuji=1:1;
for k=1:length(Wuji)

    induji=k;
    x1=x(:,:,induji);
    xwru=xwrt(:,:,induji);


    for i=1:size(jenistest1,1)+size(jenistest2,1)

        if i<=size(jenistest1,1)
            attacked_img(ind).img=stirmark_imagebenchmark(xwru,jenistest1(i,:));
            indserangan_test=jenistest1(i,1);
        else
            Jenistest2=cell2mat(jenistest2(i-size(jenistest1,1),:));
            attacked_img(ind).img=stirmark_imagebenchmark(xwru,[Jenistest2(1,1) {Jenistest2(1,2:3)}]);
            indserangan_test=Jenistest2(1,1);

        end
        data_test=[x1(:).' attacked_img(ind).img(:).' xwru(:).'];
        data_test_feats = extract_features(data_test,fitur);

        wi_test = Wi(induji);
        wd_test = de2bi(wi_test,3,'left-msb');
        indb_test = de2bi(indserangan_test,5,'left-msb');
        ground_truth_yy = bi2de([indb_test wd_test],'left-msb');
        % Y_test_single = categorical(ground_truth_yy);
        biner_ori=de2bi(ground_truth_yy,Lb,'left-msb');
        attack_ori=bi2de(biner_ori(1:length(indb)),length(indb),'left-msb');
        w_ori=bi2de(biner_ori(length(indb)+1:end),length(wd),'left-msb');


        % Prediksi dengan semua model
        Y_pred_knn_test0 = predict(knn_model, data_test_feats);
        Y_pred_tree_test0 = predict(tree_model, data_test_feats);
        [Y_pred_rf_test0,score] = predict(rf_model, data_test_feats);
        Y_pred_svm_test0 = predict(svm_model, data_test_feats);

        % Y_pred_rf_test=categorical(str2double(Y_pred_rf_test0));

        Y_test_single=double(ground_truth_yy);
        Y_pred_knn_test=str2double(char(Y_pred_knn_test0));
        Y_pred_tree_test=str2double(char(Y_pred_tree_test0));
        Y_pred_rf_test=str2double(Y_pred_rf_test0);
        Y_pred_svm_test=str2double(char(Y_pred_svm_test0));
% Y_pred_knn_test0
% Y_pred_knn_test
        %Menyimpan akurasi
        knnacc(ind,1)=double(Y_test_single==Y_pred_knn_test);
        treeacc(ind,1)=double(Y_test_single==Y_pred_tree_test);
        rfacc(ind,1)=double(Y_test_single==Y_pred_rf_test);
        svmacc(ind,1)=double(Y_test_single==Y_pred_svm_test);

        biner_knn=de2bi(double(Y_pred_knn_test),Lb,'left-msb');
        attack_knn=bi2de(biner_knn(1:length(indb)),length(indb),'left-msb');
        w_knn=bi2de(biner_knn(length(indb)+1:end),length(wd),'left-msb');
        biner_tree=de2bi(double(Y_pred_tree_test),Lb,'left-msb');
        attack_tree=bi2de(biner_tree(1:length(indb)),length(indb),'left-msb');
        w_tree=bi2de(biner_tree(length(indb)+1:end),length(wd),'left-msb');
        biner_rf=de2bi(double(Y_pred_rf_test),Lb,'left-msb');
        attack_rf=bi2de(biner_rf(1:length(indb)),length(indb),'left-msb');
        w_rf=bi2de(biner_rf(length(indb)+1:end),length(wd),'left-msb');
        biner_svm=de2bi(double(Y_pred_svm_test),Lb,'left-msb');
        attack_svm=bi2de(biner_svm(1:length(indb)),length(indb),'left-msb');
        w_svm=bi2de(biner_svm(length(indb)+1:end),length(wd),'left-msb');

        acc_a_knn(ind,1)=double(attack_knn==attack_ori);
        acc_a_tree(ind,1)=double(attack_tree==attack_ori);
        acc_a_rf(ind,1)=double(attack_rf==attack_ori);
        acc_a_svm(ind,1)=double(attack_svm==attack_ori);

        acc_w_knn(ind,1)=double(w_knn==w_ori);
        acc_w_tree(ind,1)=double(w_tree==w_ori);
        acc_w_rf(ind,1)=double(w_rf==w_ori);
        acc_w_svm(ind,1)=double(w_svm==w_ori);

%                 xx(ind,1:5)=[double(ground_truth_yy)  double(Y_pred_knn_test) double(Y_pred_tree_test) (Y_pred_rf_test) double(Y_pred_svm_test) ];
% xx1(ind,1:5)=[double(attack_ori) double(attack_knn) double(attack_tree) double(attack_rf) double(attack_svm)];
% xx2(ind,1:5)=[double(w_ori) double(w_knn) double(w_tree) double(w_rf) double(w_svm)];

        ind=ind+1;
    end
end
disp([num2str(toc) ' dt'] )

acc_knn_test=mean(knnacc)*100;
acc_tree_test=mean(treeacc)*100;
acc_rf_test=mean(rfacc)*100;
acc_svm_test=mean(svmacc)*100;

tacc_a_knn=mean(acc_a_knn)*100;
tacc_a_tree=mean(acc_a_tree)*100;
tacc_a_rf=mean(acc_a_rf)*100;
tacc_a_svm=mean(acc_a_svm)*100;

tacc_w_knn=mean(acc_w_knn)*100;
tacc_w_tree=mean(acc_w_tree)*100;
tacc_w_rf=mean(acc_w_rf)*100;
tacc_w_svm=mean(acc_w_svm)*100;

% Tampilkan hasil semua model
disp('Perbandingan Performa Model:');
results = table(...
    [acc_knn_train; acc_tree_train; acc_rf_train; acc_svm_train], ...
    [acc_knn_test; acc_tree_test; acc_rf_test; acc_svm_test], ...
    [tacc_a_knn; tacc_a_tree; tacc_a_rf; tacc_a_svm], ...
    [tacc_w_knn; tacc_w_tree; tacc_w_rf; tacc_w_svm], ...
    'VariableNames', {'Training_Accuracy', 'Test_Accuracy','Attack_Accuracy','Watermark_Accuracy'}, ...
    'RowNames', {'KNN', 'Decision Tree', 'Random Forest', 'SVM'});
disp(results);

return
% attacked_testing=stirmark_imagebenchmark(xwru,jenistest);
% data_test=[x1(:).' attacked_testing(:).' xwru(:).'];
% data_test_feats = extract_features(data_test,fitur);
% data_test_norm = (data_test - X_min) ./ (X_max - X_min);

% Ground truth
indserangan_test = jenistest(1);
wi_test = Wi(induji);
wd_test = de2bi(wi_test,3,'left-msb');
indb_test = de2bi(indserangan_test,5,'left-msb');
ground_truth_yy = bi2de([indb_test wd_test],'left-msb');
Y_test_single = categorical(ground_truth_yy);

% Prediksi dengan semua model
Y_pred_knn_test = predict(knn_model, data_test_feats);
Y_pred_tree_test = predict(tree_model, data_test_feats);
Y_pred_rf_test = predict(rf_model, data_test_feats);
Y_pred_svm_test = predict(svm_model, data_test_feats);

% Hasil prediksi
disp('====================================');
disp('Hasil Prediksi untuk Data Testing:');
disp(['Ground Truth: ', num2str(ground_truth_yy)]);
disp(['KNN: ', char(Y_pred_knn_test)]);
disp(['Decision Tree: ', char(Y_pred_tree_test)]);
disp(['Random Forest: ', char(categorical(Y_pred_rf_test))]);
disp(['SVM: ', char(Y_pred_svm_test)]);
disp('====================================');
% save data