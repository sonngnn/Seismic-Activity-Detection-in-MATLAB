% fonction Jphi

function Jphi_p = Jphi(p,p_s)
    l = length(p_s);
    vp = 3700;
    x = [p(1),p(2),p(3)];
    p = [x;t];
    x_s = [p_s(1,:),p_s(2,:),p_s(3,:)];
    %p_s = [x_s; y_s; 0; tp_s];
    S = size(p);
    %len = length(phi_p);
    Jphi_p = zeros(l,S);

    for i=1:l
        norme = norm(x-x_s,2);
        for j=1:S-1
            Jphi_p(i,j) = vp^(-1)*(x(j)-x_s(j))/norme;
        end
        Jphi_p(i,S) = 1;
    end
end