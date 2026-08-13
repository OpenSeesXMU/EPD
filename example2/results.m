% Refined 7h40m59s
clc; clear all; close all;

load Strain_Stiff_Layer_elem893.out; load Stress_Stiff_Layer_elem893.out;
load Strain_Stiff_Layer_elem893_sub_limited.out; load Stress_Stiff_Layer_elem893_sub_limited.out;
load displacement_SoilTop_FEM.out; load displacement_SoilTop_sub_limited.out;

figure(3)
plot(Strain_Stiff_Layer_elem893(16:end,13),Stress_Stiff_Layer_elem893(16:end,14),'k-',LineWidth=1.5)
hold on
plot(Strain_Stiff_Layer_elem893_sub_limited(16:end,13),Stress_Stiff_Layer_elem893_sub_limited(16:end,14),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,'fontname','Times new roman','fontsize',18)
adjustAxes(gca,[0 1.6e-4],5,[-3 5],5)

figure(4)
plot(Strain_Stiff_Layer_elem893(21:end,7),Stress_Stiff_Layer_elem893(21:end,7),'k-',LineWidth=1.5)
hold on
plot(Strain_Stiff_Layer_elem893_sub_limited(21:end,7),Stress_Stiff_Layer_elem893_sub_limited(21:end,7),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Strain')
ylabel('Stress [kPa]')
set(gca,'fontname','Times new roman','fontsize',18)
adjustAxes(gca,[-1e-4 5e-5],5,[-22 -5],5)

figure(5)
plot(displacement_SoilTop_FEM(:,1),displacement_SoilTop_FEM(:,2),'k-',LineWidth=1.5)
hold on
plot(displacement_SoilTop_sub_limited(:,1),displacement_SoilTop_sub_limited(:,2),'b--',LineWidth=1.5)
legend('Traditional','EPD limited')
xlabel('Time [s]')
ylabel('Displacement [m]')
set(gca,'fontname','Times new roman','fontsize',18)
adjustAxes(gca,[0 10],5,[-0.02 0.03],5)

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

