% Reproduction of the unit-force step test in the haptics report appendix.
% Run with MATLAB and Control System Toolbox.
material = ["Fat", "Muscle", "Bone"];
mass = [0.92, 1.06, 1.7];
damping = [1, 3, 0.1];
stiffness = [83, 497, 1000];
time = (0:0.001:5)';
force = ones(size(time));
figure;
hold on;
for i = 1:numel(material)
    system = tf(1, [mass(i), damping(i), stiffness(i)]);
    displacement = lsim(system, force, time);
    plot(time, 1000 * displacement, 'DisplayName', material(i));
end
xlabel('Time (s)');
ylabel('Displacement (mm)');
title('Simulated response to a 1 N step');
legend('Location', 'best');
grid on;
