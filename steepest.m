clc;
clear all;
f=@(x,y) (x*x-x*y+y*y)
dfx=@(x,y) (2*x-y)
dfy=@(x,y) (-x+2*y)
xi=1
yi=1/2
x=xi
y=yi
for i=1:2
    gradient=[dfx(x,y),dfy(x,y)]
    sx=-dfx(x,y)/norm(gradient)
    sy=-dfy(x,y)/norm(gradient)
    cal_alpha=@(alpha) f(x+alpha*sx,y+alpha*sy)
    alpha=fminbnd(cal_alpha,0,100)
    x=x+alpha*sx
    y=y+alpha*sy
end
f(x,y)