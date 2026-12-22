function [signal, recovered] = fm_modem(message, fs, deviation)
%FM_MODEM Complex-baseband FM modulator and differential demodulator.
if numel(message)<2 || any(~isfinite(message)) || fs<=0 || deviation<=0
    error('Need at least two finite message samples and positive fs/deviation.');
end
phase=2*pi*deviation*cumsum(message(:).')/fs;
signal=exp(1j*phase);
delta=angle(signal(2:end).*conj(signal(1:end-1)));
recovered=delta*fs/(2*pi*deviation);
end
