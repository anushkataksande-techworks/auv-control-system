%% AUV Model Parameters
% Initial illustration parameters

%Vertical Dynamics
auv.m_eff = 50;     %effective vertical mass (kg)
auv.d_w = 20;       % Vertical dampong (N.s/m)

% Headong dynamics
auv.I_eff = 10;     % Effective yaw inertia (kg.m^2}
auv.d_r = 5;        % Yaw damping (N.m.s/rad)

%Initial conditions
auv.z0 = 0;         % Initial depth (m)
auv.w0 = 0;         % Initial vertical velocity (m/s)
auv.psi0 = 0;       % Initil heading (rad)
auv.r0 = 0;         % Initial yaw rate (rad/s)

% Simulation Settings
auv.t_start = 0;
auv.t_end = 100;
auv.dt = 0.01;

%% Inital conditions vector 
auv.x0 = [auv.z0; auv.w0; auv.psi0; auv.r0];
disp('AUV parameters loaded successfully');
disp(auv);