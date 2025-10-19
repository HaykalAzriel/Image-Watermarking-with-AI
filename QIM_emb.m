function xw=QIM_emb(x1,logobw1d,nb,jenis)


delta=1/2^(nb-1);
if jenis==1 %QIM-1

    for i=1:length(logobw1d)
            k=-10:1:10;%[-4 -3 -2 -1 0 1 2 3 4]
        if logobw1d(i)==1 %Hitung Ak
            Ak=(2*k+0.5)*delta;
            [v,posmin]=min(abs(Ak-x1(i)));
            xw(i)=Ak(posmin);
        elseif logobw1d(i)==0 %Hitung Bk
            Bk=(2*k-0.5)*delta;
            [v,posmin]=min(abs(Bk-x1(i)));
            xw(i)=Bk(posmin);
        end
    end



elseif jenis==2 %QIM-2
    d0=0;
    d1=d0-delta/2;
    for i=1:length(logobw1d)
        if logobw1d(i)==0
            dn=d0;
        elseif logobw1d(i)==1
            dn=d1;
        end
        xw(i)=ceil((x1(i)+dn)/delta)*delta-dn;
    end
elseif jenis==3 %QIM-3
% delta=0.1;
% x1=[0.5 0];logobw1d=[0 1];
    for i=1:length(logobw1d)
        if logobw1d(i)==0
            xw(i)=round(x1(i)/delta)*delta+1/4*delta;
        elseif logobw1d(i)==1
            xw(i)=round(x1(i)/delta)*delta+3/4*delta;
        end
    end

% xwn=xw;
%        % delta=0.2;
%     for i=1:length(xwn)
%         % fi(i)=(xwn(i)+floor(xwn(i)/delta))*delta;
%           xw0=round(x1(i)/delta)*delta+1/4*delta;
%           xw1=round(x1(i)/delta)*delta+3/4*delta;
%         if (xwn(i)-xw0).^2<(xwn(i)-xw1).^2
%             wt(i)=0;
%         else
%             wt(i)=1;
%         end
%     end
% fi
    % delta/2
% wt
%     wt
end