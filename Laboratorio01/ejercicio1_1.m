clear, n=1; h=0.1; tfin=5;
x=-5; v=3; a=0;
pt(1)=0; px(1)=x; pv(1)=v; pa(1)=a;

for t=0:h:tfin
    if abs(t-3) < (h/2)
        v = -2; 
    end
    v = v + h*a;
    x = x + h*v;
    n = n + 1;
    pt(n)=t+h; px(n)=x; pv(n)=v; pa(n)=a;
end

subplot(2,2,1), plot(pt,pa); grid on; ylabel('Aceleracion (m/s^2)');
axis padded; 
subplot(2,2,2), plot(pt,pv); grid on; ylabel('Velocidad (m/s)');
axis padded;

subplot(2,2,3), plot(pt,px); grid on; ylabel('Posicion (m)');
axis padded;

subplot(2,2,4), plot(px,pv); grid on; ylabel('v vs x');
axis padded;