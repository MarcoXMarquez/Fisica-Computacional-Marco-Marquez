clear, h=0.1; tfin=10;
x=3; y=-4; z=5; vx=-2; vy=4; vz=6;
vvx=0; vvy=-3; vvz=5;

px(1)=x; py(1)=y; pz(1)=z;
for t=0:h:tfin
    x=x+h*vx; y=y+h*vy; z=z+h*vz;
    px(end+1)=x; py(end+1)=y; pz(end+1)=z;
end

ri=[px(1), py(1), pz(1)]; rf=[px(end), py(end), pz(end)]; dr=rf-ri;

hold on;
plot3(px, py, pz, 'k--');
quiver3(0,0,0,ri(1),ri(2),ri(3),0,'r');
quiver3(0,0,0,rf(1),rf(2),rf(3),0,'b');
quiver3(ri(1),ri(2),ri(3),dr(1),dr(2),dr(3),0,'g');
quiver3(px(1),py(1),pz(1),vvx,vvy,vvz,0,'m');

grid on; 
axis equal; 
axis padded; 
view(3);
xlabel('x (m)'); ylabel('y (m)'); zlabel('z (m)');