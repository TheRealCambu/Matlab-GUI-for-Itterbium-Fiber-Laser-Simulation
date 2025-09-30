%% INITIAL GUESS FOR THE SOLUTION OF A BOUNDARY VALUE PROBLEM %%%%%%%%%%%%%

% This function provides an initial guess for the solution of a boundary
% value problem. The pump power (Ppump) and signal power (Psign) are
% assumed to follow exponential-like functions based on the physical
% system's behavior.

function yinit = init_guess(z, a)
    % Initial guess vector:
    % yinit(1): Pump power, exponentially decaying
    % yinit(2): Signal power, exponentially growing
    % yinit(3): Counter-propagating signal power, exponentially decaying
    yinit = [exp(-a * z);    % Pump power
             exp(a * z);     % Signal power
             exp(-a * z)];   % Counter-propagating signal power
end