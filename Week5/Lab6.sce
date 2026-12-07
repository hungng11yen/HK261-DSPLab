clear; clc; xdel(winsid());

omega = linspace(-%pi, %pi, 1000);

// 3a
X1 = 1 ./ (1 - 0.1 * exp(-%i * omega));
ampX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));

scf(1);
subplot(2, 1, 1);
plot(omega, ampX1, 'b');
xtitle("X1(w) amplitude spectrum", "w", "|X1(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phaseX1, 'r');
xtitle("X1(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// 3b
X2 = 1 + exp(-%i * omega) + exp(-%i * 2 * omega) + exp(-%i * 3 * omega);
ampX2 = abs(X2);
phaseX2 = atan(imag(X2), real(X2));

scf(2);
subplot(2, 1, 1);
plot(omega, ampX2, 'b');
xtitle("X2(w) amplitude spectrum", "w", "|X2(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phaseX2, 'r');
xtitle("X2(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// bai 4
z = exp(%i * omega);
H = (z.^2) ./ (z.^2 + 0.1 * z + 0.2);
ampH = abs(H);
phaseH = atan(imag(H), real(H));

scf(3);
subplot(2, 1, 1);
plot(omega, ampH, 'b');
xtitle("H(w) amplitude spectrum", "w", "|H(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phaseH, 'r');
xtitle("H(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// bai 5
Y = (1 + exp(-%i * omega)) ./ (1 - 0.5 * exp(-%i * omega));
ampY = abs(Y);
phaseY = atan(imag(Y), real(Y));

scf(4);
subplot(2, 1, 1);
plot(omega, ampY, 'b');
xtitle("Y(w) amplitude spectrum", "w", "|Y(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phaseY, 'r');
xtitle("Y(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// 4.9a
X49a = 1 + exp(-%i*omega) + exp(-%i*2*omega) + exp(-%i*3*omega) + exp(-%i*4*omega) + exp(-%i*5*omega);
amp49a = abs(X49a);
phase49a = atan(imag(X49a), real(X49a));

scf(5);
subplot(2, 1, 1);
plot(omega, amp49a, 'b');
xtitle("4.9(a) - X(w) amplitude spectrum", "w", "|X(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phase49a, 'r');
xtitle("4.9(a) - X(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// 4.9f
X49f = zeros(omega);
for n = -4:4
    X49f = X49f + (2 - 0.5 * n) * exp(-%i * omega * n);
end
amp49f = abs(X49f);
phase49f = atan(imag(X49f), real(X49f));

scf(6);
subplot(2, 1, 1);
plot(omega, amp49f, 'b');
xtitle("4.9(f) - X(w) amplitude spectrum", "w", "|X(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phase49f, 'r');
xtitle("4.9(f) - X(w) phase spectrum", "w", "Phase [rad]");
xgrid();

// 4.9g
X49g = -2*exp(%i*2*omega) - exp(%i*omega) + exp(-%i*omega) + 2*exp(-%i*2*omega);
amp49g = abs(X49g);
phase49g = atan(imag(X49g), real(X49g));

scf(7);
subplot(2, 1, 1);
plot(omega, amp49g, 'b');
xtitle("4.9(g) - X(w) amplitude spectrum", "w", "|X(w)|");
xgrid();

subplot(2, 1, 2);
plot(omega, phase49g, 'r');
xtitle("4.9(g) - X(w) phase spectrum", "w", "Phase [rad]");
xgrid();
