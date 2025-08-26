function r = rand_customized(N)
    % Generates N random numbers between -16 and 16,
    % excluding the range (-1, 1)
    r = zeros(1, N);  % preallocate
    for i = 1:N
        while true
            val = -16 + (32) * rand; % random in [-16, 16]
            if val <= -1 || val >= 1
                r(i) = val;
                break;
            end
        end
    end
end