clc; close all; clear all;
load ele_stiff_strain.out; load ele_stiff_stress.out
load ele_stiff_strain_sub.out; load ele_stiff_stress_sub.out
load ele_stiff_strain_sub_limited.out; load ele_stiff_stress_sub_limited.out
load ele_weak_strain.out; load ele_weak_stress.out
load ele_weak_strain_sub.out; load ele_weak_stress_sub.out
load ele_weak_strain_sub_limited.out; load ele_weak_stress_sub_limited.out
load ele_rock_strain.out; load ele_rock_stress.out
load ele_rock_strain_sub.out; load ele_rock_stress_sub.out
load ele_rock_strain_sub_limited.out; load ele_rock_stress_sub_limited.out
load ele_strain_sub.out; load ele_stress_sub.out
load ele_strain_sub_limited.out; load ele_stress_sub_limited.out
load ele_strain.out; load ele_stress.out
% load nodes_disp.out; load nodes_disp_sub.out
% load nodes_vel.out; load nodes_vel_sub.out
% load nodes_accel.out; load nodes_accel_sub.out
figure(1)
plot(ele_stiff_strain(:,4),ele_stiff_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_stiff_strain_sub(:,4),ele_stiff_stress_sub(:,4),'r--',LineWidth=1.5)
plot(ele_stiff_strain_sub_limited(:,4),ele_stiff_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD method','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.001 0.0015],5,[-70.0 70.0],5)
figure(2)
plot(ele_weak_strain(:,4),ele_weak_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_weak_strain_sub(:,4),ele_weak_stress_sub(:,4),'r--',LineWidth=1.5)
plot(ele_weak_strain_sub_limited(:,4),ele_weak_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD method','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.15 0.15],5,[-20.0 20.0],5)
figure(3)
plot(ele_rock_strain(:,4),ele_rock_stress(:,5),'k-',LineWidth=1.5)
hold on
plot(ele_rock_strain_sub(:,4),ele_rock_stress_sub(:,4),'r--',LineWidth=1.5)
plot(ele_rock_strain_sub_limited(:,4),ele_rock_stress_sub_limited(:,4),'b--',LineWidth=1.5)
legend('Traditional','EPD method','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.0002 0.0003],5,[-350.0 350.0],5)
figure(4)
plot(ele_strain(:,end-119*3),ele_stress(:,end-119*5-1),'k-',LineWidth=1.5)
hold on
plot(ele_strain_sub(:,end-119*3),ele_stress_sub(:,end-119*3),'r--',LineWidth=1.5)
plot(ele_strain_sub_limited(:,end-119*3),ele_stress_sub_limited(:,end-119*3),'b--',LineWidth=1.5)
legend('Traditional','EPD method','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,"FontName",'Times New Roman','FontSize',18)
adjustAxes(gca,[-0.0002 0.0003],5,[-25.0 25.0],5)
% figure(5)
% plot(nodes_disp(:,1),nodes_disp(:,end-1),'k-',LineWidth=1.5)
% hold on
% plot(nodes_disp_sub(:,1),nodes_disp_sub(:,end-1),'r--',LineWidth=1.5)
% xlabel('Time [s]')
% ylabel('Displacement [m]')
% legend('Traditional','EPD method')
% set(gca,"FontName",'Times New Roman','FontSize',18)
% adjustAxes(gca,[0 14],5,[-0.3 0.2],5)
% figure(6)
% plot(nodes_vel(:,1),nodes_vel(:,end-1),'k-',LineWidth=1.5)
% hold on
% plot(nodes_vel_sub(:,1),nodes_vel_sub(:,end-1),'r--',LineWidth=1.5)
% legend('Traditional','EPD method')
% xlabel('Time [s]')
% ylabel('Velocity [m/s]')
% set(gca,"FontName",'Times New Roman','FontSize',18)
% adjustAxes(gca,[0 14],5,[-2.0 2.0],5)
% figure(7)
% plot(nodes_accel(:,1),nodes_accel(:,end-1),'k-',LineWidth=1.5)
% hold on
% plot(nodes_accel_sub(:,1),nodes_accel_sub(:,end-1),'r--',LineWidth=1.5)
% legend('Traditional','EPD method')
% xlabel('Time [s]')
% ylabel('Acceleration [m/s^2]')
% set(gca,"FontName",'Times New Roman','FontSize',18)
% adjustAxes(gca,[0 14],5,[-40.0 40.0],5)


function adjustAxes(gca,xRange, xTicks, yRange, yTicks)

    % 设置X轴范围和刻度
    xlim(xRange); % 设置X轴范围
    set(gca, 'XTick', linspace(xRange(1), xRange(2), xTicks)); % 设置X轴主刻度
    % 计算Y轴对称范围
    % maxAbsValue = max(abs(yRange));       % 取最大绝对值
    yMin = yRange(1); % 向下取到最近的0.1倍数
    yMax = yRange(2);  % 向上取到最近的0.1倍数
    yRange = [yMin, yMax];               % 更新Y轴范围为对称范围
    % 设置Y轴范围和刻度
    ylim(yRange); % 设置Y轴范围
    set(gca, 'YTick', linspace(yRange(1), yRange(2), yTicks)); % 设置Y轴主刻度

    % 获取当前坐标轴句柄
    ax = gca;

    % 设置坐标轴外观
    ax.Box = 'off'; % 关闭默认图框
    ax.TickDir = 'out'; % 刻度线方向设置为向外
    ax.TickLength = [0.01, 0.01]; % 主刻度线长度
    ax.XMinorTick = 'on'; % 启用X轴副刻度线
    ax.YMinorTick = 'on'; % 启用Y轴副刻度线

    % % 设置图例
    % legend('Location', 'northwest');

    % 开启网格并设置样式
    grid on; % 打开主网格线
    ax.GridLineStyle = '--'; % 主网格线为虚线
    ax.GridColor = [0.7 0.7 0.7]; % 主网格线颜色为浅灰色
    ax.GridAlpha = 0.6; % 主网格线透明度
    ax1 = axes('Position', get(ax, 'Position'), ... % 与主坐标轴位置一致
        'XAxisLocation', 'top', ... % 上方X轴
        'YAxisLocation', 'right', ... % 右侧Y轴
        'Color', 'none', ... % 背景透明
        'XColor', 'k', 'YColor', 'k');

    % 去掉辅助坐标轴的刻度
    set(ax1, 'XTick', [], 'YTick', []);
    % axes(ax);
end
