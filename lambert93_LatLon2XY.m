function [ lam93x, lam93y ] = lambert93_LatLon2XY( lat, lon )
%lonlattolam Transformation of longitudes and latitudes in Lambert93
    
    GRS_a = 6378137;
    GRS_f = 1./298.257222101;

    GRS_b = GRS_a.*(1-GRS_f);
    GRS_bb= GRS_b.*GRS_b;
    GRS_aa= 40680631590769.;
    GRS_e = sqrt((GRS_aa - GRS_bb) ./ (GRS_aa));

    n = 0.725607765053267;
    C = 11754255.4261;
    XS = 700000;
    YS = 12655612.0499;
    
    latiso = atanh(sin(lat)) - GRS_e.*atanh(GRS_e.*sin(lat));
    gamma = (lon - 0.0523598775598299).*n;
    
    R = C .* exp(-n*latiso);

    lam93x = R .*sin(gamma)+XS;
    lam93y = -R .*cos(gamma)+YS;
    
end

