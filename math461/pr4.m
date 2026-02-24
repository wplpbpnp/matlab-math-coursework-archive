%% Benjamin Stutzke and Amelia Becher: Math 461, Section 0121, November 18th 2019
%% Problem #1
X = [4 0 1 7 8 4 4 8 4;
     2 2 0 0 2 2 8 3 3;];

A1 = [1 2;
      0 1;];

A2 = [0 1;
      1 0;];

figure(1)
hold on
plot(X(1,:), X(2,:));

Y = A1*X;
plot(Y(1,:), Y(2,:));

figure(2)
hold on
plot(X(1,:), X(2,:));

Y = A2*X;
plot(Y(1,:), Y(2,:));
%%
% Transformation T2 mirrors the sailboat around the line y=x

figure(3)
hold on
plot(X(1,:), X(2,:));

B = [1/2  0;
      0  1/2;];
Y = B*X;
plot(Y(1,:), Y(2,:));

%% Problem #2
C = [1 -1;
     1  1;];
 
figure(4)
hold on
plot(X(1,:), X(2,:));

Y = C*X;
plot(Y(1,:), Y(2,:));

Y = C*Y;
plot(Y(1,:), Y(2,:));

Y = C*Y;
plot(Y(1,:), Y(2,:));

Y = C*Y;
plot(Y(1,:), Y(2,:));
%%
% The transformation causes the figure to be rotated 45 degrees counter-clockwise
% about the origin and scaled up slightly

%% Problem #3:
A=[4,-2,5,-5;-9,7,-8,0;-6,4,5,3;5,-3,8,-4];
augA=[A,zeros(4,1)];
rref(augA)
%%
% The matrix A of the transoformation T has a nontrivial solution for a 
% T(x)=0. Thus, T is not one-to-one. 
%%
% In the solution matrix, x4 is a free variable. If we set x4=s, then
% x1=3.5s, x2=4.5s, and x3=0. 
% x= s*[3.5;4.5;0;1]

%% Problem #4:
% Since there are 4 coefficients, there will be 4 rows in this matrix.
syms t; t=0; X0=[t, sin(t), cos(2*t), sin(t)*cos(t),0;];
t=1;X1=[t, sin(t), cos(2*t), sin(t)*cos(t), 0];
t=2;X2=[t, sin(t), cos(2*t), sin(t)*cos(t), 0];
t=3;X3=[t, sin(t), cos(2*t), sin(t)*cos(t), 0];
X=[X0;X1;X2;X3];
rref(X)
%%
% The reduced row echelon form of the augmented matrix clearly shows that
% there is no non-trivial solution when this set of functions is set equal
% to zero. This implies that ci must be zero and that the set of functions
% is linearly independent. 

%% Problem #5:
% X will be a matrix of the system of equations.
X=[3,7,0,0,0;5,1,0,-2,0;0,1,-2,0,0;1,16,-6,2,0];
rref(X)
%% 
% The set of polynomials has a non-trivial solution when set equal to a
% zero vector, meaning that it is not linearly independent and thus cannot
% be a basis for P3(R).
