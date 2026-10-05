%%
% * ArcLengthOfMeridian
% * Computes the ellipsoidal distance from the equator to a point at a
% * given latitude.
% * Reference: Hoffmann-Wellenhof, B., Lichtenegger, H., and Collins, J.,
% * GPS: Theory and Practice, 3rd ed.  New York: Springer-Verlag Wien, 1994.
% *
% * Inputs:
% *     phi - Latitude of the point, in radians.
% *
% * Globals:
% *     sm_a - Ellipsoid model major axis.
% *     sm_b - Ellipsoid model minor axis.
% *
% * Returns:
% *     The ellipsoidal distance of the point from the equator, in meters.
%% 
function [result] = ArcLengthOfMeridian(phi)

    % Ellipsoid model constants (actual values here are for WGS84) */
	sm_a = 6378137.0;
    sm_b = 6356752.314;

	% Precalculate n
	n = (sm_a - sm_b)/(sm_a + sm_b);

	% Precalculate alpha
	alpha = ((sm_a + sm_b) / 2.0)*(1.0 + ((n^2.0)/4.0) + ((n^4.0)/64.0));

	% Precalculate beta
	beta = (-3.0*n/2.0) + (9.0*(n^3.0)/16.0) + (-3.0*(n^5.0)/32.0);

	% Precalculate gamma
	gamma = (15.0*(n^2.0)/16.0) + (-15.0*(n^4.0)/32.0);

	% Precalculate delta
	delta = (-35.0*(n^3.0)/48.0) + (105.0*(n^5.0)/256.0);

	% Precalculate epsilon
	epsilon = (315.0*(n^4.0)/512.0);

	% Now calculate the sum of the series and return
	result = alpha*(phi + (beta*sin(2.0*phi)) + (gamma*sin(4.0*phi)) + (delta*sin(6.0*phi)) + (epsilon*sin(8.0*phi)));

end