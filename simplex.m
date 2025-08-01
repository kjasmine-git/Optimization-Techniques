clc;
clear all;
A=[1 0 0 1/4 -8 -1 9;0 1 0 1/2 -12 -1/6 3;0 0 1 0 0 1 0]
b=[0;0;1]
C=[0 0 0 3/4 -20 1/2 -6]
X=[0 0 0 0 0 0 0]
ind=[1 2 3]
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

    %sol(q,1)=sol(q,1)/alpha(q,minIndex);
    %alpha(q,:)=alpha(q,:)/alpha(q,minIndex);
    %zjcj(1,:)=zjcj(1,:)-zjcj(1,minIndex)*alpha(q,:);

    %for j=1:m
        %if j==q
           %continue;
        %end
        %sol(j,1)=sol(j,1)-sol(q,1)*alpha(j,minIndex)
        %alpha(j,:)=alpha(j,:)-alpha(q,:)*alpha(j,minIndex)
    %end
    [minElement,minIndex]=min(zjcj);
end
X(ind)=sol
maxz=(X(1,:)*C')


