% This program solves the boundary value problem (BVP) for a fiber laser 
% operating above the threshold.
% The setup assumes a diode pump with the pump and signal co-propagating.
% The `bvp4c` function is used for solving the BVP.

% Code organization:
% - The function `rate_eqs` defines the rate equations for the fiber laser.
% - The file `init_guess` specifies the initial guess for the solution.
% - The function `bound_conds` describes the boundary conditions, where 
%   the user can set pump input power and mirror reflectivities.

% User-defined parameters
Rr = 0.01;                      % Output coupler reflectivity.  
nu_p = c / (lambda_p * 1e-9);   % Pump frequency (Hz)
nu_s = c / (lambda_s * 1e-9);   % Signal frequency (Hz)

% Define the initial guess for the solution over the interval [0, L]
solinit = bvpinit(z, @init_guess); % Create an initial guess structure

% Invoke the BVP solver `bvp4c`
sol = bvp4c(@(z, y) rate_eqs(z, y, xsect), @bound_conds, solinit);

% Interpolate the solution for visualization
zsol = linspace(0, L, 300);    % Fine grid for solution evaluation
Sol = deval(sol, zsol);        % Evaluate the solution at specified points

% Plot results
figure;
hhh = plot(zsol, Sol(1, :), 'b', zsol, Sol(2, :), 'r');
set(gca, 'fontsize', 14);
set(hhh, 'linewidth', 2);
xlabel('Fiber Length [m]', 'FontSize', 14);
ylabel('Power [W]', 'FontSize', 14);
legend('Pump', 'Progressive signal', 'FontSize', 14);
grid on;
title('Pump and Signal Power vs. Fiber Length', 'FontSize', 16);

% Check boundary conditions to validate the solution
first_bound = Sol(3, end) / Sol(2, end); % First boundary condition check
second_bound = Sol(2, 1) / Sol(3, 1);    % Second boundary condition check
Pout = (1 - Rr) * Sol(2, end);           % Output power calculation

% Display output power
disp(['First Boundary Condition: ', num2str(Pout), ' W']);
disp(['Second Boundary Condition: ', num2str(Pout), ' W']);
disp(['Output Power: ', num2str(Pout), ' W']);