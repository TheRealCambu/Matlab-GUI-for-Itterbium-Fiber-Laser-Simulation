%% BOUNDARY CONDITIONS FOR THE BVP %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Definition of Boundary Conditions for the BVP
% This function specifies the boundary conditions for the fiber laser setup.

function res = bound_conds(ya, yb, Rl, Rr, Pc)
    % Input Parameters:
    % ya: Solution vector at the left boundary (z = 0)
    % yb: Solution vector at the right boundary (z = L)
    % The solution vector contains:
    %   ya(1): Pump power at z = 0
    %   ya(2): Forward signal power at z = 0
    %   ya(3): Backward signal power at z = 0
    %   yb(2): Forward signal power at z = L
    %   yb(3): Backward signal power at z = L

    % Boundary conditions:
    % 1. Pump power at z = 0 equals input pump power (ya(1) = Pc)
    % 2. Forward signal power at z = 0 matches backward signal power
    % reflected by the left mirror (ya(2) = Rl * ya(3))
    % 3. Backward signal power at z = L matches forward signal
    % power reflected by the right mirror (yb(3) = Rr * yb(2))
    res = [ ya(1) - Pc;          % Pump power condition at z = 0
            ya(2) - Rl * ya(3);  % Forward-backward signal relationship at z = 0
            yb(3) - Rr * yb(2)   % Forward-backward signal relationship at z = L
          ];
end