function wt=QIM_ext(xwn,nb,jenis)

delta=1/2^(nb-1);
if jenis==1 %QIM-1
    wt=mod(round(xwn/delta),2);
elseif jenis==2 %QIM-2
    d0=0;
    d1=d0-delta/2;
    for i=1:length(xwn)
        xw0=ceil((xwn(i)+d0)/delta)*delta-d0;
        xw1=ceil((xwn(i)+d1)/delta)*delta-d1;
        e0=(xwn(i)-xw0)^2;
        e1=(xwn(i)-xw1)^2;
        if e0<=e1
            wt(i)=0;
        else
            wt(i)=1;
        end
    end
elseif jenis==3
    for i=1:length(xwn)
        % fi(i)=(xwn(i)+floor(xwn(i)/delta))*delta;
          xw0=round(xwn(i)/delta)*delta+1/4*delta;
          xw1=round(xwn(i)/delta)*delta+3/4*delta;
        if (xwn(i)-xw0).^2<(xwn(i)-xw1).^2
            wt(i)=0;
        else
            wt(i)=1;
        end
    end

    % delta=0.2;
    % for i=1:length(xwn)
    %     fi=(xwn(i)-floor(xwn(i)/delta))*delta;
    %     if fi>=delta/2
    %         wt(i)=1;
    %     else
    %         wt(i)=0;
    %     end
    % end
end