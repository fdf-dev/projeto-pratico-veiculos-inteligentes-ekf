%%
% * MapLatLonToXY
% *
% * Converts a latitude/longitude pair to x and y coordinates in the
% * Transverse Mercator projection.  Note that Transverse Mercator is not
% * the same as UTM; a scale factor is required to convert between them.
% *
% * Reference: Hoffmann-Wellenhof, B., Lichtenegger, H., and Collins, J.,
% * GPS: Theory and Practice, 3rd ed.  New York: Springer-Verlag Wien, 1994.
% *
% * Inputs:
% *    phi - Latitude of the point, in radians.
% *    lambda - Longitude of the point, in radians.
% *    lambda0 - Longitude of the central meridian to be used, in radians.
% *
% * Returns:
% *    x, y - The x and y coordinates of the computed point.
% *
%%
function [x, y] = mercator_LatLon2XY(phi, lambda, lambda0)

    % Ellipsoid model constants (actual values here are for WGS84) */
	sm_a = 6378137.0;
    sm_b = 6356752.314;

	% Precalculate ep2
	ep2 = ((sm_a^2.0) - (sm_b^2.0))/(sm_b^2.0);

	% Precalculate nu2
	nu2 = ep2*(cos(phi))^2.0;

	% Precalculate N
	N = (sm_a^2.0)/(sm_b*sqrt(1 + nu2));

	% Precalculate t
	t = tan (phi);
	t2 = t * t;
	%tmp = (t2 * t2 * t2) - pow (t, 6.0);

	% Precalculate l
	l = lambda - lambda0;

	% Precalculate coefficients for l**n in the equations below
	% so a normal human being can read the expressions for easting
	% and northing
	% -- l**1 and l**2 have coefficients of 1.0
	l3coef = 1.0 - t2 + nu2;

	l4coef = 5.0 - t2 + 9 * nu2 + 4.0 * (nu2 * nu2);

	l5coef = (5.0 - 18.0 * t2 + (t2 * t2) + 14.0 * nu2 - 58.0 * t2 * nu2);

	l6coef = (61.0 - 58.0 * t2 + (t2 * t2) + 270.0 * nu2 - 330.0 * t2 * nu2);

	l7coef = 61.0 - 479.0 * t2 + 179.0 * (t2 * t2) - (t2 * t2 * t2);

	l8coef = 1385.0 - 3111.0 * t2 + 543.0 * (t2 * t2) - (t2 * t2 * t2);

	% Calculate easting (x)
	x = (N*cos(phi)*l + (N / 6.0*(cos(phi)^3.0)*l3coef*(l^3.0)) + (N/120.0*(cos(phi)^5.0)*l5coef*(l^5.0)) + (N/5040.0*(cos(phi)^7.0)*l7coef*(l^7.0)));

	% Calculate northing (y)
	y = (ArcLengthOfMeridian(phi) + (t/2.0*N*(cos(phi)^2.0)*(l^2.0)) + (t/24.0*N*(cos(phi)^4.0)*l4coef*(l^4.0)) + (t/720.0*N*(cos(phi)^6.0)*l6coef*(l^6.0)) + (t/40320.0*N*(cos(phi)^8.0)*l8coef*(l^8.0)));

end