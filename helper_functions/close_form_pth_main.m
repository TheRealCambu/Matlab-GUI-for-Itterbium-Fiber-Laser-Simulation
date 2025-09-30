% This program calculates the pump power threshold for a linear cavity laser
% based on the close-form model proposed by Guijun Hu et al.
% Reference: Guijun Hu et al., "Threshold characteristics of linear cavity 
% Yb3+-doped double-clad fiber laser," Elsevier Ed.
% The model assumes a two-level system.

% User-defined parameters
Rl = 0.04;                      % Right mirror reflectivity
Rr = 0.04;                      % Left mirror reflectivity
Pth = zeros(1, n_points);       % Threshold pump power (W)
nup = c / (lambda_p * 1e-9);    % Pump frequency (Hz)

% Saturation pump power
Ppsat = (h * nup * A) / (gamma_p * sigma_p * tau);

% Calculate threshold pump power for each fiber length
for i = 1:n_points
    % Gain at threshold
    Gp = ((gamma_p * sigma_p) / (2 * gamma_s * sigma_s)) * log(1 / (Rl * Rr)) ...
        - ((sigma_es * sigma_ap - sigma_ep * sigma_as) / sigma_s) * gamma_p * Nt * z(i);

    % Threshold pump power
    Pth(i) = Ppsat * (Gp + gamma_p * Nt * sigma_ap * z(i)) / (1 - exp(Gp));
end

% Plot the threshold pump power vs fiber length
figure(1);
plot(z, Pth, 'r', 'LineWidth', 1.5);
xlabel('Cavity Length [m]', 'FontSize', 14);
ylabel('Threshold Pump Power [W]', 'FontSize', 14);
title('Threshold Pump Power vs Fiber Length', 'FontSize', 15);
grid on;