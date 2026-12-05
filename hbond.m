%% Plot protein-ligand hydrogen bonds over time
% Input: hbond-num.xvg from `gmx hbond -num`

fid = fopen('hbond-num.xvg','r');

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

time = data(:,1);
hbond = data(:,2);

%% Convert ps to ns
time = time/1000;

%% Plot every 100 ps
step = 10;      % If data saved every 10 ps, this means plot every 100 ps
idx = 1:step:length(time);

figure('Color','w')

scatter(time(idx),...
        hbond(idx),...
        20,...
        [0.6 0.6 0.6],...
        'filled')

xlabel('Time (ns)','FontSize',14)
ylabel('Number of H-bonds','FontSize',14)
title('Protein-Ligand Hydrogen Bonds','FontSize',16)
grid on
box on

set(gca,...
    'FontSize',12,...
    'LineWidth',1.2)

ylim([0 max(hbond)+1])

exportgraphics(gcf,'HBonds.png','Resolution',600)