clc;
clear all;
%A=[-1 1 1 0;1 1 0 1]
%b=[1;2]
%C=[1 ;2 ;0 ;0]
A=[1 0 0 1/4 -8 -1 9;0 1 0 1/2 -12 -1/6 3;0 0 1 0 0 1 0]
b=[0;0;1]
C=[0; 0; 0 ;3/4; -20 ;1/2 ;-6]
BFS=[]
a=1:1:7
[m,n]=size(A)
d=nchoosek(n,m)
c=nchoosek(a,m)
for i=1:d
    X=zeros(1,n)
    B=A(:,c(i,:))
    if det(B)~=0
        x=[inv(B)*b]
        if all(x>0)
            X(c(i,:))=x
            BFS=[BFS;X]
        end
    end
end
Z=BFS*C
[value index]=max(Z)
sol=BFS(index,:)