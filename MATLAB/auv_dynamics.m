
function dx = auv_dynamics(~, x, auv, u)
% AUV_DYNAMICS
% Simplified 2-DOF AUV plant model
%
% States:
% x(1) = Depth (m)
% x(2) = Vertical velocity (m/s)
% x(3) = Heading (rad)
% x(4) = Yaw rate (rad/s)
%
% Inputs:
% u(1) = Vertical force (N)
% u(2) = Yaw moment (N.m)
% u(3) = Vertical disturbance (N)
% u(4) = Yaw disturbance (N.m)

%% Extract states
w = x(2);
r = x(4);

%% Extract control inputs and disturbances
Fz = u(1);
N = u(2);
Dz = u(3);
Dpsi = u(4);

%% Vertical dynamics
zdot = w;
wdot = (Fz - auv.d_w*w + Dz) / auv.m_eff;

%% Heading dynamics
psidot = r;
rdot = (N - auv.d_r*r + Dpsi) / auv.I_eff;

%% State derivative vector
dx = [zdot;
      wdot;
      psidot;
      rdot];

end
