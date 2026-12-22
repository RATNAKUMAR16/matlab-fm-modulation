function test_fm_modem
message=[0.2 -0.3 0.5 0.1]; [s,r]=fm_modem(message,100,5);
assert(numel(s)==numel(message) && numel(r)==numel(message)-1);
assert(max(abs(r-message(2:end)))<1e-10);
end
