clear, h=0.01; x=0; y=0; z=0;
vx=3; vy=4; vz=5; g=-10;
px(1)=x; py(1)=y; pz(1)=z;

while z >= 0
    x = x + h*vx;
    y = y + h*vy;
    z = z + h*vz;
    vz = vz + h*g;
    px(end+1)=x; py(end+1)=y; pz(end+1)=z;
end

plot3(px,py,pz); grid on;
xlabel('x'); ylabel('y'); zlabel('z');
axis equal; axis padded; view(3);