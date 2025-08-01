clc;
clear all;
A=[1 1 1 0 0;1 3 0 1 0;1 -1 0 0 1]
b=[2;3;1]
C=[3 2 0 0]
X=[0 0 0 0]
%Phase-I
ind=[3 4 5]
C1=[0 0 0 0 1]
CB1=C1(ind)
B=A(:,ind)
sol=inv(B)*b
alpha=inv(B)*A
zjcj=CB1*alpha-C1
[maxElement,maxIndex]=max(zjcj)
while maxElement>0
    column=alpha(:,maxIndex);
    [m,n]=size(column);
    for i=1:m
        if column(i)>0
        ratio(i)=sol(i)/column(i)
        else
            ratio(i)=inf;
        end
    end
    [p,q]=min(ratio);
    ind(1,q)=maxIndex;
    CB1=C1(ind)
    B=A(:,ind)
    sol=inv(B)*b
    alpha=inv(B)*A
    zjcj=CB1*alpha-C1
    [maxElement,maxIndex]=max(zjcj);
end
ind
%Phase-II
CB=C(ind)
col=[1 2 3 4]
A2=A(:,col)
alpha2=alpha(:,col)
ZJCJ=CB*alpha2-C
[minElement,minIndex]=min(ZJCJ)
while minElement<0
    column=alpha2(:,minIndex)
    [m,n]=size(column);
    for i=1:m
        if column(i)>0
        ratio(i)=sol(i)/column(i)
        else
            ratio(i)=inf
        end
    end
    [p,q]=min(ratio)
    ind(1,q)=minIndex
    CB=C(ind)
    B=A2(:,ind)
    sol=inv(B)*b
    alpha2=inv(B)*A2
    ZJCJ=CB*alpha2-C
    [minElement,minIndex]=min(ZJCJ)
end
X(ind)=sol
maxz=(X(1,:)*C')



   