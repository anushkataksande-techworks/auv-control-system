%% AUV CLOSED-LOOP DEPTH CONTROL

clear;
clc;
close all;

%% Load Vehicle Parameters;
run('auv_parameters.m');

%% PID gains
gains.Kp = 400;
gains.Ki = 100;
gains.Kd = 150;
gains.Fmax = 100;

%% desired depth
depth_ref = 5;

%% Initial State
% [Depth; Vertical velocity; Heading; Yaw Rate; Integral errer]

x0 = [0; 0; 0; 0; 0];

%% Simulation setup
tspan = [0 40];

%% Closed-loop ODE function
odeFcn = @(t,x) auv_depth_closedloop( ...
    t, x, auv, depth_ref, gains);

%% Solver Settings
options = odeset('RelTol',1e-6,'AbsTol',1e-8);

%% Run simulation
[t,x] = ode45(odeFcn, tspan, x0, options);

%% Extract Results

depth = x(:,1);
vertical_velocity = x(:,2);

%% Plot Depth Tracking

figure('Name','AUV Closed Loop Depth Control');

subplot(2,1,1);
plot(t,depth,'LineWidth',1.5);
hold on;
yline(depth_ref,'--r', 'Desired Depth');
grid on;
xlabel('Time (s)');
ylabel('Depth (m)');
title('AUV Depth Tracking');

subplot(2,1,2);
plot(t,vertical_velocity,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Vertical velocity (m/s)');
title('Vertical Velocity Response');

%% Calculte Performance
depth_error = depth_ref - depth;

fprintf('\n---DEPTH CONTROL RESILTS---\n');

fprintf('Final Depth: %.4f m\n',depth(end));
fprintf('Final Error: %.4f m\n',depth_error(end));
fprintf('Maximum Depth: %.4f m\n',max(depth));

disp('Closed-loop depth simulation completed.');

