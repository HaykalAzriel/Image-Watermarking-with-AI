function hasil=imagewatermarking(alfa)
% SWT-DCT-SVD-QIM
% clear all
% close all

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

%[1 (swt/dwt on) 1 (dst on) 1 (dct/fft on) 1/2 (svd/qr) 1 (cpt on)];
sub_eksis=[1 1 1 1 1];

% sub_eksis=[2 1 0 1 1];%berhasil di semua subband (Ari)
sub_eksis=[2 0 1 1 1];%berhasil di semua subband (Haykal)
% sub_eksis=[2 1 0 2 1];%berhasil di semua subband (Rizal)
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
%Membaca file citra host
x=imread([folderhost 'airplane.png']);
x=rgb2gray(x);
% x=imread('wall-e.png');
%Resize ukuran citra
x1=double(imresize(x,[resolusihost resolusihost]));
%Membaca file watermark
logo=imread([folderwatermark 'logo tel-u.png'],'png');
%Mengubah ukuran watermark
logor=imresize(logo,[size(x1,1)/blok size(x1,2)/blok]);
%Ubah ke grayscale
logogray=rgb2gray(logor);
%Ubah ke B/W
logobw=~im2bw(logogray,0.0000001);
%Ubah ke 1-D
logobw1d=logobw(:);


x2=reshape(x1,[size(x1,1)*size(x1,2),1]);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%EMBEDDING%%%%%%%%%%%%%%
[xwr,So,U0,U1,V0,V1,pn0,pn1]=embedding_image(x1,x2,logobw1d,alfa,alfass,L,sub_eksis,Ldek,sub,nb,jenis, blok,mode);

%%%Menghitung Imperseptiblity dan Payload
mse=mean(mean((x1-xwr).^2));
psnr=10*log10(255^2/mse);
C=1/L;

%%%%%%%%%%%%%%%%%%
%%SERANGAN
%%%%%%%%%%%%%%%%%%
jenisserangan=[2 90];
attacked_img=stirmark_imagebenchmark(xwr,jenisserangan);

% attacked_img=xwr;
% %%%%%%%%%%%Generate Dataset%%%%%%%%%%%%
% dataset(1,:)=[x2 ;0]';
% 
% dataset(2,:)=[stirmark_imagebenchmark((x1),[16 0.01]);0];
% dataset(3,:)=[stirmark_imagebenchmark((x1),[1 100]);0];
% dataset(4,:)=[stirmark_imagebenchmark((x1),[2 10]);0];
% dataset(5,:)=[stirmark_imagebenchmark((xwr),[16 0.01]);1];
% dataset(6,:)=[stirmark_imagebenchmark((xwr),[1 100]);1];
% dataset(7,:)=[stirmark_imagebenchmark((xwr),[2 10]);1];
% 
% datawatermarking=dataset;
% save dataMLI datawatermarking
% 
% 
% return


% attacked_img=xwr;

% if jenisserangan==0
%     xwn=xwr;
% elseif jenisserangan==1
%     %Serangan noise
% varnoise=0.000000005;
% xwn=imnoise(xwr,'gaussian',0,varnoise);
% elseif jenisserangan==2 %Kompresi
%     qf=75;
%     imwrite(xwr,'gambar_sementara.jpeg','jpg','Quality',qf)
%     xwn=double(imread('gambar_sementara.jpeg'));
% elseif jenisserangan==3 %
%     attacked_img=stirmark_imagebenchmark(xw,jenisserangan(2));
% end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%EXTRACTION%%%%%%%%%%%%%%
wt=extraction_image(attacked_img,logobw1d,L,alfa,alfass,sub_eksis,Ldek,sub,blok,nb,jenis,mode,So,U0,U1,V0,V1,pn0,pn1);

ber=mean(mean(abs(wt-double(logobw1d))));
hasil.ber=ber;
hasil.psnr=psnr;
hasil.payload=C;
hasil


%Ubah ke 2-D
logobw2d=reshape(wt,[size(logor,1) size(logor,2)]);
figure(1),clf,
subplot(121),imshow(logobw)
subplot(122),imshow(logobw2d)






%
% %Segmentasi
% seg=xw(L*i-L+1:L*i,1);%segmentasi
% %SWT
% Sw=swt(seg,Ldek,'haar');
% %DST
% s_dst=dst(Sw(sub,:));
% %DCT
% Swdct=dct(s_dst);
% %SVD
% [U,S,V]=svd(Swdct);
% %CPT
% % [r, theta_rad, theta_deg] = ctp(S(1),S(2));
% % rext(i)=r;
% % [r, theta_rad, theta_deg(i)] = ctp(S(1),S(2));
% [r, theta_rad(i), theta_deg] = ctp(S(1),S(2));
% %QIM embedding
% % r_emb(i)=QIM_emb(r,logobw1d(i),nb,jenis);
% % theta_emb(i)=QIM_emb(theta_deg,logobw1d(i),nb,jenis);


