%% Problem 4
A = [8 4 -1 6 -1;
    9 5 -4 8 4;
    -3 1 -9 4 11;
    -6 -4 6 -7 -8;
    0 4 -7 10 -7;];

[B, pivots] = rref(A);
basis = A(:, pivots)

%% Problem 5
A = rand(4, 2)*rand(2, 4)
rank(A)

b = rand(4, 1)

if(rank([A b]) == rank(A))
    fprintf("System is consistent.\n");
else
    fprintf("System is inconsistent.\n");
    
    x = A\b;
    error_v = b - (A*x);
    
    [B, pivots] = rref(A);
    col_space = A(:, pivots);
    [m, n] = size(col_space);
    
    rref([col_space error_v])
    % There is a pivot in every column => linearly independent, so the
    % error vector is orthogonal to the column space of A
    
    error = norm(error_v)
    
    for i=1:10
        x = rand(4, 1);
        if(norm(b - (A*x)) > error)
            fprintf("Larger\n");
        else
            fprintf("Smaller\n");
        end
    end
end