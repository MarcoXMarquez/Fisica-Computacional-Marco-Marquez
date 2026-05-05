clear, h=0.01; y=1; vy=0.1; g=-10; t=0;
py(1)=y; pv(1)=vy; pt(1)=t; pa(1)=g; n=1;

while y >= 0
    vy = vy + h*g;
    y = y + h*vy;
    t = t + h;
    n = n + 1;
    py(n)=y; pv(n)=vy; pt(n)=t; pa(n)=g;
end

subplot(2,2,1), plot(pt,pa); grid on; ylabel('a (m/s^2)'); axis padded;
subplot(2,2,2), plot(pt,pv); grid on; ylabel('v (m/s)'); axis padded;
subplot(2,2,3), plot(pt,py); grid on; ylabel('y (m)'); axis padded;
subplot(2,2,4), plot(py,pv); grid on; ylabel('v vs y'); axis padded;