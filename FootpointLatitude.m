%%
% * FootpointLatitude
% * Computes the footpoint latitude for use in converting transverse
% * Mercator coordinates to ellipsoidal coordinates.
% *
% * Reference: Hoffmann-Wellenhof, B., Lichtenegger, H., and Collins, J.,
% *   GPS: Theory and Practice, 3rd ed.  New York: Springer-Verlag Wien, 1994.
% *
% * Inputs:
% *   y - The UTM northing coordinate, in meters.
% *
% * Returns:
% *   The footpoint latitude, in radians.
%%
function [result] = FootpointLatitude(y)

    % Ellipsoid model constants (actual values here are for WGS84) */
	sm_a = 6378137.0;
    sm_b = 6356752.314;

	% Precalculate n (Eq. 10.18)
	n = (sm_a - sm_b)/(sm_a + sm_b);

	% Precalculate alpha_ (Eq. 10.22)
	% (Same as alpha in Eq. 10.17)
	alpha_ = ((sm_a + sm_b)/2.0)*(1 + ((n^2.0)/4) + ((n^4.0)/64));

	% Precalculate y_ (Eq. 10.23)
	y_ = y/alpha_;

	% Precalculate beta_ (Eq. 10.22)
	beta_ = (3.0*n/2.0) + (-27.0*(n^3.0)/32.0) + (269.0*(n^5.0)/512.0);

	% Precalculate gamma_ (Eq. 10.22)
	gamma_ = (21.0*(n^2.0)/16.0) + (-55.0*(n^4.0)/32.0);

	% Precalculate delta_ (Eq. 10.22)
	delta_ = (151.0*(n^3.0)/96.0) + (-417.0*(n^5.0)/128.0);

	% Precalculate epsilon_ (Eq. 10.22)
	epsilon_ = (1097.0*(n^4.0)/512.0);

	% Now calculate the sum of the series (Eq. 10.21)
	result = y_ + (beta_*sin(2.0*y_)) + (gamma_*sin(4.0*y_)) + (delta_*sin(6.0*y_)) + (epsilon_*sin(8.0*y_));

end