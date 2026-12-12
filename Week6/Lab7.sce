clc; clear;

// Bai 5: DFT 20 diem cua sin(2*pi*2*n/20)
N = 20; n = 0:N-1;
x = sin(2*%pi*2*n/N);
X5 = clean(fft(x, -1));
disp("Bai 5 - X(k):"); disp(X5);
clf();
plot2d3(n, x);
plot(n, x, "bo");
t = 0:0.05:N-1;
plot(t, sin(2*%pi*2*t/N), "r--");
a = gca();
a.data_bounds = [-0.5, -1.2; 19.5, 1.2];
xtitle("Tin hieu x(n) = sin(2*pi*2*n/20)", "n", "x(n)");
legend(["x(n)"; "Mau x(n)"; "sin lien tuc"]);
xgrid();

// Bai 6
function y = circ_conv_dft(x, h)
    y = real(fft(fft(x, -1) .* fft(h, -1), 1));
endfunction

function y = circ_conv_direct(x, h)
    N = length(x);
    y = zeros(1, N);
    for n = 0:N-1
        for k = 0:N-1
            y(n+1) = y(n+1) + x(k+1) * h(modulo(n-k+N, N) + 1);
        end
    end
endfunction

x = [1 2 3 4 5];
h = [2 -1 0 1 3];
y1 = circ_conv_dft(x, h);
y2 = circ_conv_direct(x, h);
disp("Bai 6 - dung DFT:"); disp(y1);
disp("Bai 6 - truc tiep:"); disp(y2);
disp("Bai 6 - chenh lech:"); disp(max(abs(y1 - y2)));

// Bai 7
function y = lin_conv_dft(x, h)
    L = length(x) + length(h) - 1;
    xp = [x, zeros(1, L - length(x))];
    hp = [h, zeros(1, L - length(h))];
    y = real(fft(fft(xp, -1) .* fft(hp, -1), 1));
endfunction

x = [1 2 3 4 5];
h = [1 -1 2];
y1 = lin_conv_dft(x, h);
y2 = conv(x, h);
disp("Bai 7 - dung DFT:"); disp(y1);
disp("Bai 7 - lenh conv:"); disp(y2);
disp("Bai 7 - chech lech:"); disp(max(abs(y1 - y2)));

// Bai 8
x = rand(1, 126);
g = rand(1, 126);
y1 = conv(x, g);// pp1
y2 = ifft(fft([x zeros(1,120)]) .* fft([g zeros(1,120)]));// pp2
y3 = ifft(fft([x zeros(1,125)]) .* fft([g zeros(1,125)]));// pp3
y4 = ifft(fft([x zeros(1,130)]) .* fft([g zeros(1,130)]));// pp4
mprintf("Bai 8 - do dai: PP1 = %d, PP2 = %d, PP3 = %d, PP4 = %d\n", ..
        length(y1), length(y2), length(y3), length(y4));
mprintf("PP2: chenh lech = %e\n", max(abs(y2 - y1(1:246))));
mprintf("PP3: chenh lech = %e\n", max(abs(y3 - y1)));
mprintf("PP4: chenh lech = %e\n", max(abs(y4(1:251) - y1)));
mprintf("PP4: 5 mau cuoi = %e\n", max(abs(y4(252:256))));
