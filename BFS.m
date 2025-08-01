clc;
clear all;
A=[-1 1 1 0;1 1 0 1]
b=[1;2]
C=[1 ;2 ;0 ;0]
BFS=[]
a=1:1:4
[m,n]=size(A)
sol=zeros(n,1)
d=nchoosek(n,m)
c=nchoosek(a,m)
for i=1:d
    X=[0 0 0 0]
    B=A(:,c(i,:))
    if det(B)~=0
        x=[inv(B)*b]
        if all(x>0)
            X(C(i,:))=x
            BFS=[BFS;X]
        end
    end
end