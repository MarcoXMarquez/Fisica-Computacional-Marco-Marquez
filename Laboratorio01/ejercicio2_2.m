clear, h=0.01; v0=2; ang=30; g=-10;
vx=v0*cosd(ang); vy=v0*sind(ang);
x=0; y=0; px(1)=x; py(1)=y;

while y >= 0
    x = x + h*vx;
    y = y + h*vy;
    vy = vy + h*g;
    px(end+1)=x; py(end+1)=y;
end

plot(px,py); grid on; xlabel('x (m)'); ylabel('y (m)');