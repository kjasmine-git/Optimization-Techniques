clc;
clear all;
A=[5 3;1 2];
B=[30;18];
C=[10 6];
points=[];
x1=0:1:max(B)
for i=1:length(B)
    x2(i,:)=(B(i)-A(i,1)*x1)/A(i,2)
    plot(x1,x2(i,:))
    hold on
end
%x21=(B(1)-A(1,1)*x1)/A(1,2)
%x22=(B(2)-A(2,1)*x1)/A(2,2)
%x23=(B(3)-A(3,1)*x1)/A(3,2)
%plot(x1,x21,x1,x22,x1,x23);
xlabel('x1');
ylabel('x2');
%legend('x1+2x2=2000','x1+x2=1500','x2=600')
grid on
for i=1:length(B)
    px1=find(x1==0)
    px2=find(x2(i,:)==0)
    a=x1(:,[px2,px1])
    b=x2(i,[px2,px1])
    points=[points;a;b]
end

%px1=find(x1==0)
%px2=find(x21==0)
%a=x1(:,[px2,px1])
%b=x21(:,[px2,px1])
%qx1=find(x1==0)
%qx2=find(x22==0)
%c=x1(:,[qx2,qx1])
%d=x22(:,[qx2,qx1])
%e=[0 600]
for i=1:length(A)
    A1=A(i,:);
    B1=B(i,:);
    for j=i+1:length(A)
        A2=A(j,:);
        B2=B(j,:);
        A3=[A1;A2];
        B3=[B1;B2];
        X=A3\B3
        points=[points;X']
        %solution=[solution X]
    end
end
%points=[a; b; c; d; e; solution']
for i=1:length(points)
    if A*points(i,:)'<=B
       obj(i,:)=sum(points(i,:)*C');
    end
end
p=max(obj)
m=find(obj==p)
os=points(m,:)
    





        

