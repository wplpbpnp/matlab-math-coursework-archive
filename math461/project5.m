%% Benjamin Stutzke and Amelia Becher: Math 461, Section 0121, December 9th 2019
%% Problem #1: 
A= randi([1,10],6,6);
polynomial=poly(A)
function_roots= roots(poly(A))
product=prod(function_roots)
determinant=det(A)
Check_1= max(max(abs(determinant-product)))
%%
% Since the check is very close to zero, we can say that the roots of the
% characteristic polynomial of A and the determinant of A are the same. 

%% Problem #2:
A=[-6,4,0,9;-3,0,1,6;-1,-2,1,0;-4,4,0,7];
B=eig(A);
E1=null(A-B(1)*eye(4));
E2=null(A-B(2)*eye(4));
Emult=null(A-B(3)*eye(4));
E3=Emult(:,1);
E4=Emult(:,2);
P=[E1,E2,E3,E4]
D=inv(P)*A*P
Check_2= max(max(abs(P*D*inv(P)-A))) 
%% Problem #3:
T=[15,-66,-44,-33;0,13,21,-15;1,-15,-21,12;2,-18,-22,8];
G=eig(T);
Vmult=null((T-G(2)*eye(4)));
V1=Vmult(:,1)
V2=Vmult(:,2)
V3=null((T-G(1)*eye(4)))
V4=null((T-G(3)*eye(4)))
P=[V1,V2,V3,V4];
TB=inv(P)*T*P
%%
% B= {V1,V2,V3,V4}

%% Problem #4:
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
%%
% x_k+2 = Qx_k+1 = QQx_k
%%
% x_k+n = (Q^n)(x_k)
%%
% as k,n go to infinity, Q^n goes to zero
%%
% so x_k+n goes to the zero vector

[V D] = eig(Q)

p = V(:,1)
Q*p

%% Problem #5:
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

%% Problem #6:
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