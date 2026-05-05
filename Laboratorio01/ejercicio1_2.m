clear, h=0.01; tfin=10;
x=3; y=-4; vx=4; vy=-3;
vvx=-3; vvy=5; 
px(1)=x; py(1)=y;

for t=0:h:tfin
    x = x + h*vx;
    y = y + h*vy;
    px(end+1)=x; py(end+1)=y;
end

ri=[px(1), py(1)]; rf=[px(end), py(end)]; dr=rf-ri;
hold on;
quiver(0,0,ri(1),ri(2),0,'r','LineWidth',1.5,'DisplayName','r_i');
quiver(0,0,rf(1),rf(2),0,'b','LineWidth',1.5,'DisplayName','r_f');
quiver(ri(1),ri(2),dr(1),dr(2),0,'g','LineWidth',2,'DisplayName','\Delta r');
quiver(px(1),py(1),vvx,vvy,0,'m--','DisplayName','V viento');

grid on; 
axis equal; 
axis padded; 
legend show;