clc;
clear all;
A=[1 1 1 0 0;1 3 0 1 0;1 -1 0 0 1]
b=[2;3;1]
M=100000;
C=[3 2 0 0 -M]
X=[0 0 0 0 0]
ind=[3 4 5]
CB=C(ind)
B=A(:,ind)
sol=inv(B)*b
alpha=inv(B)*A
zjcj=CB*alpha-C
[minElement,minIndex]=min(zjcj)
while minElement<0
    column=alpha(:,minIndex);
    [m,n]=size(column);
    for i=1:m
        if column(i)>0
        ratio(i)=sol(i)/column(i)
        else
            ratio(i)=inf;
        end
    end
    [p,q]=min(ratio);
    ind(1,q)=minIndex;
    CB=C(ind);
    B=A(:,ind);
    sol=inv(B)*b;
    alpha=inv(B)*A;
    zjcj=CB*alpha-C;
    [minElement,minIndex]=min(zjcj);
end
X(ind)=sol
maxz=(X(1,:)*C')


