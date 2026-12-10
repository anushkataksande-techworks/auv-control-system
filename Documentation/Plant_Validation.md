
# AUV Plant Validation

## 1. Objective
Validate the simplified 2-DOF AUV plant model
using open-loop simulation.

## 2. Test Configuration
- Simulation duration: 100 seconds (confirm from parameters)
- Vertical force: 10 N
- Yaw moment: 2 N.m
- Input activation: 2 to 8 seconds
- Vertical disturbance: 0 N
- Yaw disturbance: 0 N.m
- Initial states: Zero

## 3. Expected Behaviour
- Depth increases under positive vertical force.
- Vertical velocity decays after force removal.
- Heading increases under positive yaw moment.
- Yaw rate decays after moment removal.

## 4. Validation Results
To be populated using MATLAB numerical results.

## 5. Conclusion
The initial simulation plots exhibit the expected
qualitative behaviour of the simplified 2-DOF model.
Quantitative validation is pending.
