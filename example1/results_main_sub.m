% clc; close all; clear all;
% 
% load ele_stiff_strain.out; load ele_stiff_stress.out
% load ele_stiff_strain_sub.out; load ele_stiff_stress_sub.out
% load ele_stiff_strain_sub_limited.out; load ele_stiff_stress_sub_limited.out
% load ele_weak_strain.out; load ele_weak_stress.out
% load ele_weak_strain_sub.out; load ele_weak_stress_sub.out
% load ele_weak_strain_sub_limited.out; load ele_weak_stress_sub_limited.out
% load ele_rock_strain.out; load ele_rock_stress.out
% load ele_rock_strain_sub.out; load ele_rock_stress_sub.out
% load ele_rock_strain_sub_limited.out; load ele_rock_stress_sub_limited.out
% load ele_strain_sub.out; load ele_stress_sub.out
% load ele_strain_sub_limited.out; load ele_stress_sub_limited.out
% load ele_strain.out; load ele_stress.out
% load nodes_disp.out; load nodes_disp_sub.out; load nodes_disp_sub_limited.out
% load nodes_vel.out; load nodes_vel_sub.out; load nodes_vel_sub_limited.out
% load nodes_accel.out; load nodes_accel_sub.out; load nodes_accel_sub_limited.out

figure(1)
plot(ele_stiff_strain(:,4),ele_stiff_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_stiff_strain_sub_limited(:,4),ele_stiff_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.001 0.0015],5,[-75.0 75.0],5)

figure(2)
plot(ele_weak_strain(:,4),ele_weak_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_weak_strain_sub_limited(:,4),ele_weak_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.15 0.15],5,[-20.0 20.0],5)

figure(3)
plot(ele_rock_strain(:,4),ele_rock_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_rock_strain_sub_limited(:,4),ele_rock_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.0002 0.0003],5,[-350.0 350.0],5)

figure(4)
plot(ele_strain(:,end-119*3),ele_stress(:,end-119*5-1),'k-',LineWidth=1.5)
hold on
plot(ele_strain_sub_limited(:,end-119*3),ele_stress_sub_limited(:,end-119*3),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.0002 0.0003],5,[-25.0 25.0],5)

figure(5)
plot(nodes_disp(:,1),nodes_disp(:,end-1),'k-',LineWidth=1.5)
hold on
plot(nodes_disp_sub_limited(:,1),nodes_disp_sub_limited(:,end-1),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Time [s]')
ylabel('Displacement [m]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[0 14],5,[-0.3 0.2],5)

figure(6)
plot(nodes_vel(:,1),nodes_vel(:,end-1),'k-',LineWidth=1.5)
hold on
plot(nodes_vel_sub_limited(:,1),nodes_vel_sub_limited(:,end-1),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Time [s]')
ylabel('Velocity [m/s]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[0 14],5,[-2.0 2.0],5)

figure(7)
plot(nodes_accel(:,1),nodes_accel(:,end-1),'k-',LineWidth=1.5)
hold on
plot(nodes_accel_sub_limited(:,1),nodes_accel_sub_limited(:,end-1),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Time [s]')
ylabel('Acceleration [m/s^2]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[0 14],5,[-40.0 40.0],5)

function adjustAxes(gca,xRange, xTicks, yRange, yTicks)
    xlim(xRange);
    set(gca, 'XTick', linspace(xRange(1), xRange(2), xTicks));
    ylim(yRange);
    set(gca, 'YTick', linspace(yRange(1), yRange(2), yTicks));

    ax = gca;
    ax.Box = 'off';
    ax.TickDir = 'out';
    ax.TickLength = [0.01, 0.01];
    ax.XMinorTick = 'on';
    ax.YMinorTick = 'on';

    grid on;
    ax.GridLineStyle = '--';
    ax.GridColor = [0.7 0.7 0.7];
    ax.GridAlpha = 0.6;
    ax1 = axes('Position', get(ax, 'Position'), ...
        'XAxisLocation', 'top', ...
        'YAxisLocation', 'right', ...
        'Color', 'none', ...
        'XColor', 'k', 'YColor', 'k');
    set(ax1, 'XTick', [], 'YTick', []);
end

