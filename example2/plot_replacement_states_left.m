clc; clear; close all;

modelDir = fileparts(mfilename('fullpath'));
if isempty(modelDir), modelDir = pwd; end
cd(modelDir);

timesToPlot = [1.50 3.00 7.00 10.00];
dt = 0.01;
activeColor = [0.85 0.05 0.05];
inactiveColor = [0.05 0.15 0.85];
activeLineWidth = 1.25;
inactiveLineWidth = 1.0;

% Approximate the deformed structural frame using the recorded top-node displacement.\n% The displacement is distributed linearly along the height because all structural node displacements were not recorded.
useApproxTopDisp = true;
deformScale = 10.0;

nodes = readNodeFile('Node.tcl');
elems = readFrameElementFile('Elements.tcl');
changeData = load('ChangeStep.mat');
changeStep = double(changeData.ChangeStep(:));

if numel(changeStep) ~= size(elems, 1)
    error('ChangeStep length (%d) does not match frame element count (%d).', numel(changeStep), size(elems, 1));
end

coords = zeros(size(nodes,1), 3);
tags = nodes(:,1);
coords(:,1:3) = nodes(:,2:4);
maxZ = max(coords(:,3));

if useApproxTopDisp && exist('displacement_StruTop_sub.out','file')
    topDisp = load('displacement_StruTop_sub.out');
else
    topDisp = [];
end

fig = figure('Color','w','Position',[100 50 430 900]);
tl = tiledlayout(4,1,'TileSpacing','compact','Padding','compact');

for k = 1:numel(timesToPlot)
    t = timesToPlot(k);
    step = round(t / dt);
    active = changeStep > 0 & changeStep <= step;

    plotCoords = coords;
    if ~isempty(topDisp)
        ux = interp1(topDisp(:,1), topDisp(:,2), t, 'linear', 'extrap');
        uy = interp1(topDisp(:,1), topDisp(:,3), t, 'linear', 'extrap');
        uz = interp1(topDisp(:,1), topDisp(:,4), t, 'linear', 'extrap');
        shape = plotCoords(:,3) / maxZ;
        plotCoords(:,1) = plotCoords(:,1) + deformScale * ux * shape;
        plotCoords(:,2) = plotCoords(:,2) + deformScale * uy * shape;
        plotCoords(:,3) = plotCoords(:,3) + deformScale * uz * shape;
    end

    ax = nexttile;
    hold(ax, 'on');
    for i = 1:size(elems, 1)
        n1 = elems(i,2);
        n2 = elems(i,3);
        i1 = find(tags == n1, 1);
        i2 = find(tags == n2, 1);
        if isempty(i1) || isempty(i2)
            continue;
        end
        if active(i)
            c = activeColor;
            lw = activeLineWidth;
        else
            c = inactiveColor;
            lw = inactiveLineWidth;
        end
        p1 = plotCoords(i1,:);
        p2 = plotCoords(i2,:);
        plot3(ax, [p1(1) p2(1)], [p1(2) p2(2)], [p1(3) p2(3)], '-', ...
            'Color', c, 'LineWidth', lw);
    end

    axis(ax, 'equal');
    axis(ax, 'off');
    view(ax, [-37 22]);
    xlim(ax, [-13 13]);
    ylim(ax, [-8 8]);
    zlim(ax, [0 30]);
    title(ax, sprintf('T = %.2f s   replaced: %d/%d', t, nnz(active), numel(active)), ...
        'FontName','Times New Roman','FontSize',13,'FontWeight','normal');
end

title(tl, 'Replacement states of structural elements', ...
    'FontName','Times New Roman','FontSize',14,'FontWeight','bold');

exportgraphics(fig, 'replacement_states_left.png', 'Resolution', 600);
exportgraphics(fig, 'replacement_states_left.pdf', 'ContentType', 'vector');

fprintf('Saved replacement_states_left.png and replacement_states_left.pdf\n');
for k = 1:numel(timesToPlot)
    step = round(timesToPlot(k) / dt);
    active = changeStep > 0 & changeStep <= step;
    fprintf('T = %.2f s, step = %d, replaced = %d/%d\n', ...
        timesToPlot(k), step, nnz(active), numel(active));
end

function nodes = readNodeFile(filename)
    txt = fileread(filename);
    lines = regexp(txt, '\r?\n', 'split');
    nodes = [];
    pat = '^\s*node\s+(\d+)\s+([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)\s+([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)\s+([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)';
    for i = 1:numel(lines)
        tok = regexp(lines{i}, pat, 'tokens', 'once');
        if isempty(tok), continue; end
        nodes(end+1,:) = [str2double(tok{1}), str2double(tok{2}), str2double(tok{3}), str2double(tok{4})]; %#ok<AGROW>
    end
end

function elems = readFrameElementFile(filename)
    txt = fileread(filename);
    lines = regexp(txt, '\r?\n', 'split');
    elems = [];
    pat = '^\s*element\s+dispBeamColumn\s+(\d+)\s+(\d+)\s+(\d+)';
    for i = 1:numel(lines)
        tok = regexp(lines{i}, pat, 'tokens', 'once');
        if isempty(tok), continue; end
        elems(end+1,:) = [str2double(tok{1}), str2double(tok{2}), str2double(tok{3})]; %#ok<AGROW>
    end
end


