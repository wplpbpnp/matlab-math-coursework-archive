%% Problem 4
Q = [0.90   0.01    0.09;
     0.01   0.90    0.01;
     0.09   0.09    0.90;];
 
for k=0:10:100
    Q.^k
end

%% 
% The values in the diagonal of Q become very small

%%
% x_k+1 = Qx_k
% x_k+2 = Qx_k+1 = QQx_k
% x_k+n = (Q^n)(x_k)
% as k,n go to infinity, Q^n goes to zero
% so x_k+n goes to the zero vector

[V D] = eig(Q)

p = V(:,1)
Q*p

%% Problem 5
figure(1)
hold on

A = [1.1    0.2;
     0.6    0.8;];

x = [1; -4];
T=x;
for j=1:15
    x=A*x;
    T=[T x];
end
plot(T(1,:),T(2,:),'or'), grid

x = [-1; 4];
T=x;
for j=1:10
    x=A*x;
    T=[T x];
end
plot(T(1,:),T(2,:),'*g'), grid

x = [2; -5];
T=x;
for j=1:10
    x=A*x;
    T=[T x];
end
plot(T(1,:),T(2,:),'+b'), grid

x = [-2; 5];
T=x;
for j=1:10
    x=A*x;
    T=[T x];
end
plot(T(1,:),T(2,:),'ob'), grid

%%
% The center of the graph is a saddle point

[V D] = eig(A)

%%
% The first eigenvalue is > 1 but the second is < 1.
% This confirms the initial guess.

%% Problem 6
figure(2)
hold on

A = [0.8    0.5;
     -.1    1.0;];
 
y = [1  -1  2  -2;
    -4   4 -5   5;];

c = ['or', '*g', '+b', 'ob'];

for i=1:4
    x = y(:,1);
    T = x;
    for j=1:50
        x = A*x;
        T = [T x];
    end
    plot(T(1,:),T(2,:),c(i)), grid
end

%%
% The center of the graph is an attractor

[V D] = eig(A)

abs_lam_1 = sqrt(real(D(1,1))^2 + imag(D(1,1))^2)
abs_lam_2 = sqrt(real(D(2,2))^2 + imag(D(2,2))^2)

%%
% Both abs_lam_1 and abs_lam_2 are < 1, so the origin is an attractor
