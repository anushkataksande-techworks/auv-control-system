# AUV Mathematical Model

## 1. Introduction

This document describes the simplified mathematical model developed for the Autonomous Underwater Vehicle (AUV) control system.

The initial model considers two independent degrees of freedom:

- Vertical motion (depth dynamics)
- Heading motion (yaw dynamics)

The model is intended for initial controller development and simulation.

## 2. Vertical Motion Dynamics

### Governing equations

Using Newton's second law:

\[
m_e\dot{w}=F_z-d_ww+D_z
\]

\[
\dot{z}=w
\]

Where:

- z: Vehicle depth (m)
- w: Vertical velocity (m/s)
- Fz: Applied vertical force (N)
- me: Effective vertical mass (kg)
- dw: Vertical damping coefficient (N·s/m)
- Dz: External vertical disturbance (N)

### State equations

\[
\dot{w}=\frac{F_z-d_ww+D_z}{m_e}
\]

\[
\dot{z}=w
\]

Positive depth and positive vertical force are defined downward.

## 3. Heading Motion Dynamics

### Governing equations

Using rotational Newton's second law:

\[
I_e\dot{r}=N-d_rr+D_\psi
\]

\[
\dot{\psi}=r
\]

Where:

- ψ: Heading angle (rad)
- r: Yaw angular velocity (rad/s)
- N: Applied yaw moment (N·m)
- Ie: Effective yaw inertia (kg·m²)
- dr: Yaw damping coefficient (N·m·s/rad)
- Dψ: External yaw disturbance (N·m)

### State equations

\[
\dot{r}=\frac{N-d_rr+D_\psi}{I_e}
\]

\[
\dot{\psi}=r
\]

Positive yaw increases the heading angle, measured clockwise from North.

## 4. State-Space Representation

State vector:

\[
x=[z,w,\psi,r]^T
\]

Control input vector:

\[
u=[F_z,N]^T
\]

Disturbance vector:

\[
d=[D_z,D_\psi]^T
\]

Complete state equation:

\[
\dot{x}=
\begin{bmatrix}
w\\
(F_z-d_ww+D_z)/m_e\\
r\\
(N-d_rr+D_\psi)/I_e
\end{bmatrix}
\]

Output equation:

\[
y=[z,\psi]^T
\]

## 5. Modeling Assumptions

1. Vertical and heading dynamics are initially independent.
2. Effective mass and inertia are constant.
3. Hydrodynamic damping is represented by linear damping.
4. External disturbances are modeled as applied forces and moments.
5. The model does not initially include cross-axis coupling.
6. Positive depth is downward.
7. Heading is measured clockwise from North.

## 6. Model Limitations

This is an initial simplified 2-DOF model, not a complete six-degree-of-freedom underwater vehicle model.

The effects of nonlinear hydrodynamics, buoyancy, restoring forces, actuator dynamics and cross-axis coupling are not fully represented.

These effects may be introduced in subsequent development phases.

## 7. Next Development Step

Implement the mathematical equations in MATLAB, verify the nominal dynamic response, and subsequently develop the corresponding Simulink plant model.
