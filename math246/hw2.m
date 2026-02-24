% Jason Kim, Ben Stutzke
% Math 246 Spring 2020 Matlab Project 2

%% Problem 1a
syms t
f = sqrt(t);
laplace(f)
%% Problem 1b
f = t*exp(3*t)*sin(2*t);
laplace(f)

%% Problem 2a
clear all
syms s;
ilaplace((8*s^2-4*s+12)/(s*(s^2+4)))

%% Problem 2b
clear all
syms s
ilaplace(((s-2)*exp(-s))/(s^2-4*s+3))

%% Problem 3a
clear all
a = [-3,0,2;1,-1,0;-2,-1,0];
[V,D]=eig(a)

%% Problem 3b
clear all
syms t;
a = [1,1,1;2,1,-1;0,-1,1];
expm(a*t)

%% Problem 4a
syms x y
eqn1 = (1 - y)*(2*x - y) == 0;
eqn2 = (2 + x)*(x - 2*y) == 0;
eqns = [eqn1 eqn2];
vars = [x y];
sln = solve(eqns, vars);
X = sln.x
Y = sln.y

%% 
% The stationary solutions are (0,0) (-2, 1) (2, 1) and (-2, -4)

%% Problem 4b
eq1 = (1 - y)*(2*x - y);
eq2 = (2 + x)*(x - 2*y);
eqs = [eq1 eq2];
J = jacobian(eqs, vars)

%% Problem 4c-d.
for i=1:1:length(sln.x)
    A = subs(subs(J,x,sln.x(i)), y, sln.y(i))
    lambas = eig(A)
end

%% Problen 4e
% Point (0,0) is a saddle, unstable, not repelling
%
% Point (-2, 1) is a clockwise spiral source, unstable, repelling
%
% Point (2, 1) is a nodal sink, stable, attracting
%
% Point (-2, -4) is a counterclockwise spiral source, unstable, repelling

%% Problem 4f
[u v] = meshgrid(-4:0.1:4, -5:0.1:2);
du = (1 - v).*(2.*u - v);
dv = (2 + u).*(u - 2.*v);
r = ( du.^2 + dv.^2 ).^0.5;
px = du./r;
py = dv./r;
quiver(u,v,px,py);

%% Problem 5
clear all
syms t;
psi=[2*exp(-2*t),-exp(-t)*sqrt(2)*sin(sqrt(2)*t),exp(-t)*sqrt(2)*cos(sqrt(2)*t);...
    -2*exp(-2*t),exp(-t)*cos(sqrt(2)*t),exp(-t)*sin(sqrt(2)*t);...
    exp(-2*t),-exp(-t)*sqrt(2)*sin(sqrt(2)*t)-exp(-t)*cos(sqrt(2)*t),-exp(-t)*sin(sqrt(2)*t)+exp(-t)*sqrt(2)*cos(sqrt(2)*t)];
deriv = diff(psi,t);
inverse = inv(psi);
simplify(deriv*inverse)

%% Problem 6a
syms x1(t) x2(t) x3(t)
A = [1  -1   4;
     3   2  -1;
     2   1  -1];
X = [x1; x2; x3];
odes = diff(X) == A*X;
[x1sol, x2sol, x3sol] = dsolve(odes);
x1sol = simplify(x1sol)
x2sol = simplify(x2sol)
x3sol = simplify(x3sol)

%% Problem 6b
A = [1  1   2;
     0  2   2;
     -1 1   3];
C = X(0) == [2;0;1];
odes = diff(X) == A*X;
[x1sol, x2sol, x3sol] = dsolve(odes, C);
x1sol = simplify(x1sol)
x2sol = simplify(x2sol)
x3sol = simplify(x3sol)