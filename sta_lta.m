% STA et LTA

function [tp, np] = sta_lta(az, Fe, Tl, TL, gamma, to)
    Nl = Fe*Tl;
    NL = Fe*TL;
    vNl = ones(1,Nl);
    vNL = ones(1,NL);
    len = length(az);

    %STA_w = conv(az.^2, vNl);
    %LTA_w = conv(az.^2, vNL);
    for i=1:Nl
        vNl(i) = 1; 
    end
    for j=1:NL
        vNL(i) = 1;
    end
    %k = zeros(len);
    STA_w2 = conv(az.^2, vNl);
    LTA_w2 = conv(az.^2, vNL);

    for n=1:len
        %k(n) = 19000;
        STA = STA_w2(n+Nl+NL)/Nl;
        LTA = LTA_w2(n+NL)/NL;
       
        if (STA/LTA > gamma)
            %k(n) = n;
            break;
        end

    end

    np = NL + n;
    
    tp = to + (np - 1)/Fe;
end