% Benjamin Stutzke
% Math 461 Section 0121
% MATLAB Project 1
% September xx 2019

%% Problem 1
A = [1 3 1 1 3;
     2 -2 1 2 8;
     3 1 2 -1 -1;];

B = rref(A);
linsolve(B(:, 1:4), B(:, 5))

%% Problem 2
A = randi(100, 4, 6)
u = randi(100, 6, 1)

b = A * u

x = A\b

% MATLAB did not give the solution u because there are many solutions
% to this system, and MATLAB converged on a different solution

rref([A b])

%% Problem 3
velocity = [0, 2, 4, 6, 8, 10];
force = [0, 2.9, 14.8, 39.6, 74.3, 119];

p = polyfit(velocity, force, 5);
fprintf("p(x) = %fx^5 + %fx^4 + %fx^3 + %fx^2 + %fx + %f\n", p(1), p(2), p(3), p(4), p(5));

fprintf("\n");

p = polyfit(velocity, force, 2);
fprintf("p(x) = %fx + %f\n", p(1), p(2));

%% Problem 4
A = randi(100, 10, 10);
B = randi(100, 10, 10);

C = A * B;
D = (B') * (A');
E = inv(B) * inv(A);

max(max(abs(D-C')))
max(max(abs(E-inv(C))))

%% Problem 5
E = eye(10);
E(3, 3) = 0;
E(3, 7) = 1;
E(7, 7) = 0;
E(7, 3) = 1;

E * randi(100, 10, 10)

%% Problem 6
A = randi(100, 6, 6);
[A eye(6)]
D = rref([A eye(6)]);
max(max(abs(D(:, 7:12)-inv(A))))

