%% AUV OPEN-LOOP DYAMNICS SIMULATION

% Project: Autonomous Underwater Vehicle Control System

clear;
clc;
close all;

%% Load Parameters
run('auv_parameters.m');

%% Initial Conditions
x0 = auv.x0;

%% Simulation Time
tspan = [auv.t_start auv.t_end];

%% Input Configuration
%Apply inputs between 2 and 8 seconds

inputFcn = @(t)[...
    10*(t>=2 && t<8);  % Vertical Force (N)
    2*(t>=2 && t<8);   % Yaw moment (N.m)
    0;                 % Vertical disturbance (N)
    0];                % Yaw Disturbance (N.m)

%% Solve Differential Equations
odeFcn = @(t,x) auv_dynamics(t,x,auv,inputFcn(t));

options = odeset('RelTol',1e-6, 'AbsTol', 1e-8);

[t,x] = ode45(odeFcn,tspan, x0, options);

%% Extract States
depth = x(:,1);
vertical_velocity = x(:,2);
heading = rad2deg(x(:,3));
yaw_rate = rad2deg(x(:,4));

%% Plot Results

figure('Name','AUV Vertical Dynamics');

subplot(2,1,1);
plot(t, depth, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Depth (m)');
title('AUV Depth Response');

subplot(2,1,2);
plot(t,vertical_velocity,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Vertical Velocity (m/s)');
title('Vertical Velocity Response');

figure('Name','AUV Heading Dynamics');

subplot(2,1,1);
plot(t, heading, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Heading (deg)');
title('AUV Heading Response');

subplot(2,1,2);
plot(t,yaw_rate,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Yaw Rate (deg/s)');
title('AUV Yaw rate response');

disp('AUV simulation compeleted successfully.');