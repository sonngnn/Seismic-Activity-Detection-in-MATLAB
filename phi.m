% fonction phi

function phi_p = phi(p, p_s)
    l = length(p);
    vp = 7300;
    %[tp_s,~] = sta_lta(list(s).sismo(:,3), Fe, Tl, TL, Gamma, to);
    x = [p(1,:),p(2,:),p(3,:)];
    p = [x;t];
    x_s = [p_s(1,:),p_s(2,:),p_s(3,:)];
    %p_s = [x_s; y_s; 0; tp_s];
    S = size(p);
    phi_p = zeros(l);

    for s=1:S
        %x_s = [list(s).LON(:,1), list(s).LAT(:,1)];
        %y_s = [list(s).LON(:,2), list(s).LAT(:,2)];
        %p_s(s) = [x_s(s),y_s(s), 0, tp(s)];
    
        m_tp_s = sta_lta(list(s).sismo(:,3), Fe, Tl, TL, Gamma, to);
    
        phi_p(s) = t - m_tp_s + vp^(-1)*norm(x-x_s(s),2);
    end 
