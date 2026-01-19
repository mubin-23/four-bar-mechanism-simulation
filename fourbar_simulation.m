% fourbar_simulation.m
% MATLAB simulation of a planar four-bar linkage
% This script visualizes the motion of a four bar mechanism

clear
clc
close all

%link lengths
L1 = 10; %ground dist btw two pivots on the ground
L2 = 4;  %crank
L3 = 7.5;  %coupler
L4 = 6;  %rocker

theta2 = linspace(0,20*pi,500); %crank angle [adjust the second and third argument to control animation speed]

o2 = [0,0];
o4 = [L1,0];

% position of point A easy to find basic stuff duh!
Ax = L2*cos(theta2);
Ay = L2*sin(theta2);

% to store pos of B corresponding to every theta2
Bx = zeros(size(theta2));
By = zeros(size(theta2));

for i = 1 : length(theta2)
    d = sqrt((o4(1)-Ax(i))^2 + (o4(2)-Ay(i))^2);
    a = (L3^2+d^2-L4^2)/(2*d);
    %temp = L3^2 - a^2;
    %h = sqrt(max(temp,0));
    h = sqrt(L3^2 - a^2);

    Px = Ax(i)+a*(o4(1)-Ax(i))/d;
    Py = Ay(i)+a*(o4(2)-Ay(i))/d;

    Bx(i) = Px-h*(o4(2)-Ay(i))/d;
    By(i) = Py+h*(o4(1)-Ax(i))/d;

end


figure
axis equal
axis ([-20 20 -20 20])
grid on
hold on

for i = 1:length(theta2)
    cla

    % links
    plot([o2(1) Ax(i)], [o2(2) Ay(i)] , 'r','LineWidth',2)
    plot([Ax(i) Bx(i)], [Ay(i) By(i)], 'g','LineWidth',2)
    plot([Bx(i) o4(1)], [By(i) o4(2)], 'b','LineWidth',2)
    plot([o2(1) o4(1)], [o2(2) o4(2)], 'k','LineWidth',3)
    

    %joints
    plot(o2(1),o2(2),'ko','MarkerFaceColor','k')
    plot(o4(1),o4(2),'ko','MarkerFaceColor','k')
    plot(Ax(i),Ay(i),'ko','MarkerFaceColor','k')
    plot(Bx(i),By(i),'ko','MarkerFaceColor','k')

    title('Four bar mechanism simulation') %atleast thats what i tried to do
    drawnow

end


% First ever simulation.Damn the amount of bugs i had to fix only god
% understands how this stuff even works.