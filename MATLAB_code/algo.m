%% clean the terminal and workspace
clear;
clc;
close all;

T=type_table('FxPt');

%constants in fixed point
W0_8=fi(1,1,2+10,10);                   %Q2.10
W1_8=fi(0.7071 - 0.7071j,1,1+11,11);    %Q1.11
W2_8=fi(-1j,1,1+11,11);                 %Q1.11
W3_8=fi(-0.7071 - 0.7071j,1,1+11,11);   %Q1.11

%parameter
N=8;
n_seeds=100;

%files handler 
fileID = fopen('input_data.txt','w');
fileID2 = fopen('output_data.txt','w');

for seed=1:n_seeds
    rng(seed);
    %randomize the input and cast it 
    x_float=rand_customized(N)+1j*rand_customized(N) ;
    x=cast(x_float,'like',T.x);
    %making the mex file
    if(seed==1)
        buildInstrumentedMex core_algo -args {x,T,W0_8,W1_8,W2_8,W3_8}
    end
    %calculate the output
    [X]=core_algo_mex(x,T,W0_8,W1_8,W2_8,W3_8);
    for k = 1:length(x)
    % Extract real and imag parts
    xr = real(x(k));
    xi = imag(x(k));

    %producing the inputs in a file to make verification using SV
    % Convert to binary string with sign bit
    xr_bin = bin(xr);  % returns string of bits
    xi_bin = bin(xi);

    % Make Verilog-style 12'bxxxx
    fprintf(fileID, '%s\n', xr_bin);
    fprintf(fileID, '%s\n', xi_bin);
    end

    for o = 1:length(x)
    % Extract real and imag parts
    xr = real(X(o));
    xi = imag(X(o));

    % Convert to binary string with sign bit
    xr_bin = bin(xr);  % returns string of bits
    xi_bin = bin(xi);

    %make a readable format 
    %001100110011
    %110011110111
    %............
    fprintf(fileID2, '%s\n', xr_bin);
    fprintf(fileID2, '%s\n', xi_bin);
    end
    %calculate the output using MATLAB golden function
    X_matlab = fft(x_float, 8);  % 8-point FFT  
    %calulate the avg error
    avg_error(seed)=abs(mean(X_matlab-X));

    %SQNR
    signal_power = mean(abs(double(X_matlab)).^2);
    noise_power  = mean(abs(double(X_matlab) - double(X)).^2);
    SQNR(seed)   = 10*log10(signal_power / noise_power);

end


%closing files and plotting the results 
fclose(fileID);
fclose(fileID2);
figure;
plot(1:n_seeds,avg_error,'LineWidth',2);
grid on;
xlabel('seed','FontSize',14);
xlabel('avg error','FontSize',14);

figure;
plot(1:n_seeds, SQNR,'LineWidth',2);
grid on;
xlabel('Seed','FontSize',14);
ylabel('SQNR (dB)','FontSize',14);