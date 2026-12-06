clc;
clear;
close all;

data = readtable('FINAL_RESULTS.csv');

% Extract frame
if ismember('Frame',data.Properties.VariableNames)
    x = data.Frame;
else
    x = (1:height(data))';
end

% Binding free energy
G_complex = data.TOTAL;

% Moving average
G_smooth = movmean(G_complex,10);

% Mean and standard deviation
G_mean = mean(G_complex,'omitnan');
G_std = std(G_complex,'omitnan');

% Plot
figure('Color','w');

plot(x,G_complex,'Color',[0.75 0.75 0.75]);
hold on;
plot(x,G_smooth,'b','LineWidth',2);
yline(G_mean,'r--','LineWidth',1.5);

xlabel('Frame');
ylabel('Binding Free Energy (kcal/mol)');
title('MM-GBSA Binding Free Energy');

legend('Raw data','Smoothed data','Mean energy');
grid on;
box on;

fprintf('Mean = %.3f kcal/mol\n',G_mean);
fprintf('SD = %.3f kcal/mol\n',G_std);

% Save figure
exportgraphics(gcf,'MMGBSA_Total.png','Resolution',600);
savefig('MMGBSA_Total.fig');