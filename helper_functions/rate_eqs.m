%% RATE EQUATIONS GOVERNING A FIBER LASER SYSTEM

% This function contains the rate equations governing a fiber laser system

function dP = rate_eqs(y, gamma_p, gamma_s, Nt, tau, h, A, nu_p, nu_s, ...
                       sigma_ap, sigma_as, sigma_ep, sigma_es, sigma_s, sigma_p)

    % Compute powers
    Pp_sat = (h * nu_p * A) / (gamma_p * sigma_p * tau); % Saturation pump power (W)
    Ps_sat = (h * nu_s * A) / (gamma_s * sigma_s * tau); % Saturation laser power (W)

    % Population inversion (n2) and ground state population (n1)
    num = sigma_ap * sigma_s * Ps_sat * y(1) + sigma_as * sigma_p * Pp_sat * (y(2) + y(3));
    den = sigma_p * sigma_s * (Ps_sat * y(1) + Pp_sat * (y(2) + y(3) + Ps_sat));
    n2 = num / den;  % Upper-state population
    n1 = 1 - n2;     % Ground-state population

    % Rate equations
    dP = zeros(3, 1); % Preallocate output
    dP(1) = gamma_p * Nt * (sigma_ep * n2 - sigma_ap * n1) * y(1);  % Pump power
    dP(2) = gamma_s * Nt * (sigma_es * n2 - sigma_as * n1) * y(2);  % Forward signal power
    dP(3) = -gamma_s * Nt * (sigma_es * n2 - sigma_as * n1) * y(3); % Backward signal power
end

