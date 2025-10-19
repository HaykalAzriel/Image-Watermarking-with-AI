function [r, theta, phi] = ctp_3d(x, y, z)
    % Menghitung radius (r)
    r = sqrt(x^2 + y^2 + z^2);
    
    % Menghitung sudut theta (sudut azimutal)
    theta = atan2(y, x);
    
    % Menghitung sudut phi (sudut elevasi)
    phi = atan2(z, sqrt(x^2 + y^2));
end