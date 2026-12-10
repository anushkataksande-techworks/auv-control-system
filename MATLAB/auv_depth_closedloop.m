function dx = auv_depth_closedloop(~, x, auv, ref, gains)

% AUV_DEPTH_CLOSEDLOOP
% Closed Loop AUV depth control using PID

%% Extract states
w = x(2);
r = x(4);
integral_error = x(5);

%% Calculate Depth error
depth_error = ref - x(1);

%% PID controller - derivative on measurement
Fz_raw = (gains.Kp*depth_error + gains.Ki*integral_error - gains.Kd*w);

%% Actuator force saturation
Fz = max(min(Fz_raw, gains.Fmax), -gains.Fmax);

%% Simple conditional integral (anti-windup)
if(Fz_raw == Fz) || (Fz_raw>Fz && depth_error<0) || (Fz_raw<Fz && depth_error>0)

    integral_dot = depth_error;
else
    integral_dot = 0;
end

%% Vertical Plant Dynamics

zdot = w;
wdot = (Fz - auv.d_w*w)/(auv.m_eff);

%% Heading Dynamics (no heading input)
psidot = r;
rdot = (-auv.d_r*r)/ auv.I_eff;

%% State derivative vector

dx = [zdot; wdot; psidot; rdot; integral_dot];
end
