%%
% * MapXYToLatLon
% *
% * Converts x and y coordinates in the Transverse Mercator projection to
% * a latitude/longitude pair.  Note that Transverse Mercator is not
% * the same as UTM; a scale factor is required to convert between them.
% *
% * Reference: Hoffmann-Wellenhof, B., Lichtenegger, H., and Collins, J.,
% *   GPS: Theory and Practice, 3rd ed.  New York: Springer-Verlag Wien, 1994.
% *
% * Inputs:
% *   x - The easting of the point, in meters.
% *   y - The northing of the point, in meters.
% *   lambda0 - Longitude of the central meridian to be used, in radians.  
% *
% * Returns:
% *   phi, lambda - The latitude and longitude in radians.
% *
% * Remarks:
% *   The local variables Nf, nuf2, tf, and tf2 serve the same purpose as
% *   N, nu2, t, and t2 in MapLatLonToXY, but they are computed with respect
% *   to the footpoint latitude phif.
% *
% *   x1frac, x2frac, x2poly, x3poly, etc. are to enhance readability and
% *   to optimize computations.
% *
%%
function [phi, lambda] = mercator_XY2LatLon(x, y, lambda0)

    % Ellipsoid model constants (actual values here are for WGS84) */
	sm_a = 6378137.0;
    sm_b = 6356752.314;

	% Get the value of phif, the footpoint latitude.
	phif = FootpointLatitude(y);

	% Precalculate ep2
	ep2 = ((sm_a^2.0) - (sm_b^2.0))/(sm_b^2.0);

	% Precalculate cos (phif)
	cf = cos(phif);

	% Precalculate nuf2
	nuf2 = ep2*(cf^2.0);

	% Precalculate Nf and initialize Nfpow 
	Nf = (sm_a^2.0)/(sm_b*sqrt(1 + nuf2));
	Nfpow = Nf;

	% Precalculate tf
	tf = tan (phif);
	tf2 = tf * tf;
	tf4 = tf2 * tf2;

	% Precalculate fractional coefficients for x**n in the equations
	% below to simplify the expressions for latitude and longitude.
	x1frac = 1.0/(Nfpow*cf);

	Nfpow = Nfpow*Nf;   % now equals Nf**2)
	x2frac = tf/(2.0*Nfpow);

	Nfpow = Nfpow*Nf;   % now equals Nf**3)
	x3frac = 1.0/(6.0*Nfpow*cf);

	Nfpow = Nfpow*Nf;   % now equals Nf**4)
	x4frac = tf/(24.0*Nfpow);

	Nfpow = Nfpow*Nf;   % now equals Nf**5)
	x5frac = 1.0/(120.0*Nfpow*cf);

	Nfpow = Nfpow*Nf;   % now equals Nf**6)
	x6frac = tf/(720.0*Nfpow);

	Nfpow = Nfpow*Nf;   % now equals Nf**7)
	x7frac = 1.0/(5040.0*Nfpow*cf);

	Nfpow = Nfpow*Nf;   % now equals Nf**8)
	x8frac = tf/(40320.0*Nfpow);

	% Precalculate polynomial coefficients for x**n.
	% -- x**1 does not have a polynomial coefficient.
	x2poly = -1.0 - nuf2;

	x3poly = -1.0 - 2*tf2 - nuf2;

	x4poly = 5.0 + 3.0*tf2 + 6.0*nuf2 - 6.0*tf2*nuf2 - 3.0*(nuf2*nuf2) - 9.0*tf2*(nuf2*nuf2);

	x5poly = 5.0 + 28.0*tf2 + 24.0*tf4 + 6.0*nuf2 + 8.0*tf2*nuf2;

	x6poly = -61.0 - 90.0*tf2 - 45.0*tf4 - 107.0*nuf2 + 162.0*tf2*nuf2;

	x7poly = -61.0 - 662.0*tf2 - 1320.0*tf4 - 720.0*(tf4*tf2);

	x8poly = 1385.0 + 3633.0*tf2 + 4095.0*tf4 + 1575*(tf4*tf2);

	% Calculate latitude
	phi = phif + x2frac*x2poly*(x*x) + x4frac*x4poly*(x^4.0) + x6frac*x6poly*(x^6.0) + x8frac*x8poly*(x^8.0);

	% Calculate longitude
	lambda = lambda0 + x1frac*x + x3frac*x3poly*(x^3.0) + x5frac*x5poly*(x^5.0) + x7frac*x7poly*(x^7.0);

end