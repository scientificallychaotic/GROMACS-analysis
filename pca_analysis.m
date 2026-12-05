clc;
clear;
close all;

fid = fopen('pca2d.xvg','r');

data = [];

while ~feof(fid)
    line = fgetl(fid);

    if startsWith(line,'@') || startsWith(line,'#')
        continue;
    end

    vals = sscanf(line,'%f');

    if numel(vals) >= 2
        data(end+1,:) = vals(1:2)';
    end
end

fclose(fid);

PC1 = data(:,1);
PC2 = data(:,2);

time = 1:length(PC1);

figure

scatter(PC1,PC2,15,time,'filled')

xlabel('PC1')
ylabel('PC2')
title('PCA Conformational Space')

colormap(jet)
colorbar
box off
figure

histogram2(PC1,PC2,...
    'DisplayStyle','tile',...
    'ShowEmptyBins','off');

xlabel('PC1')
ylabel('PC2')
title('Free Energy Landscape Projection')
colorbar
% Save figure as PNG (300 dpi)
exportgraphics(gcf,'PCA_PC1_PC2.png','Resolution',300);

% Save MATLAB figure
savefig('PCA_PC1_PC2.fig');