clc;
clear all;
a=[30 40 55]
b=[15 20 40 50]
C=[5 2 4 3;6 4 9 5;2 3 8 1]
m=length(a)
n=length(b)
for i=1:m+n-1
    mincost=min(C,[],"all")
    [p,q]=find(C==mincost)
    xpq=min(a(p(1)),b(q(1)))
    if a(p(1))<b(q(1))
        a(p(1))=a(p(1))-xpq
        b(q(1))=b(q(1))-xpq
        C(p(1),:)=inf
        x(p(1),q(1))=xpq
    else
        a(p(1))=a(p(1))-xpq
        b(q(1))=b(q(1))-xpq
        C(:,q(1))=inf
        x(p(1),q(1))=xpq
    end
end





