% This MATLAB script plots a sine wave.
% It generates a vector of x values from 0 to 2*pi,
% calculates the corresponding y values as sin(x),
% and plots the result.

% Define the range of x values
x = linspace(0, 2*pi, 1000);

% Calculate the sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Plot of Sine Wave');
grid on; % Add a grid for better readability