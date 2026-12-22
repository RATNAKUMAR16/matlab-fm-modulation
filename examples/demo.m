addpath('../src');
fs=1000; t=(0:199)/fs; message=0.6*sin(2*pi*5*t);
[s,decoded]=fm_modem(message,fs,50);
subplot(2,1,1); plot(t,real(s)); title('Real part of complex-baseband FM'); grid on;
subplot(2,1,2); plot(t(2:end),message(2:end),t(2:end),decoded); legend('Message','Recovered'); grid on;
