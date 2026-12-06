
clc;
clear;
close all;

%% Load data
data = readtable('FINAL_RESULTS.csv');

%% Extract frame and energy components
frame = data.Frame;

VDW = data.VDW;
EEL = data.EEL;
POLAR = data.POLAR;
SASA = data.SASA;
TOTAL = data.TOTAL;

%% Plot energy components
figure('Color','w','Position',[100 100 1000 700]);

subplot(3,2,1)
plot(frame,VDW,'LineWidth',1);
title('Van der Waals Energy');
xlabel('Frame');
ylabel('Energy (kcal/mol)');

subplot(3,2,2)
plot(frame,EEL,'LineWidth',1);
title('Electrostatic Energy');
xlabel('Frame');
ylabel('Energy (kcal/mol)');

subplot(3,2,3)
plot(frame,POLAR,'LineWidth',1);
title('Polar Solvation Energy');
xlabel('Frame');
ylabel('Energy (kcal/mol)');

subplot(3,2,4)
plot(frame,SASA,'LineWidth',1);
title('Non-polar Solvation Energy');
xlabel('Frame');
ylabel('Energy (kcal/mol)');

subplot(3,2,[5 6])
plot(frame,TOTAL,'LineWidth',1.2);
hold on;
plot(frame,movmean(TOTAL,25),'LineWidth',2);
title('Total Binding Free Energy');
xlabel('Frame');
ylabel('Energy (kcal/mol)');
legend('Raw','Moving Average');

sgtitle('MMGBSA Energy Components');

exportgraphics(gcf,'MMGBSA_Components.png','Resolution',600);
