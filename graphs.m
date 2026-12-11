% Результаты экспериментов OpenROAD для АЛУ и умножителя-накопителя.
projectDir = fileparts(mfilename('fullpath'));
sweep = readtable(fullfile(projectDir, 'data', 'PPA_sweep.csv'), 'TextType', 'string');
technology = readtable(fullfile(projectDir, 'data', 'PPA_technology.csv'), 'TextType', 'string');
designs = ["alu", "sat_mac"];
titles = ["АЛУ", "SAT MAC"];

%% Влияние тактового периода на Nangate45
fig = figure('Color', 'white', 'Position', [100 100 1100 600]);
tiledlayout(2, 3);

for row = 1:numel(designs)
    data = sweep(sweep.design == designs(row), :);
    data = sortrows(data, 'fmax_mhz');
    frequency = data.fmax_mhz;

    nexttile;
    plot(frequency, data.power_w * 1000, '-o', 'LineWidth', 1.5);
    formatAxes(titles(row), 'Расчётная частота, МГц', 'Мощность, мВт');

    nexttile;
    plot(frequency, data.area_um2, '-o', 'LineWidth', 1.5);
    formatAxes(titles(row), 'Расчётная частота, МГц', 'Площадь, мкм²');

    nexttile;
    plot(frequency, data.setup_ns, '-o', 'LineWidth', 1.5);
    yline(0, '--');
    formatAxes(titles(row), 'Расчётная частота, МГц', 'Запас setup, нс');
end
exportgraphics(fig, fullfile(projectDir, 'fig1.png'), 'Resolution', 150);

%% Сравнение технологических платформ
fig = figure('Color', 'white', 'Position', [140 140 1100 600]);
tiledlayout(2, 3);

for row = 1:numel(designs)
    data = technology(technology.design == designs(row), :);
    % Порядок подписей по оси X совпадает с порядком строк в таблице.
    platform = categorical(data.platform, unique(data.platform, 'stable'), 'Ordinal', true);

    nexttile;
    bar(platform, data.power_w * 1000);
    formatAxes(titles(row), 'Платформа', 'Мощность, мВт');

    nexttile;
    bar(platform, data.area_um2);
    formatAxes(titles(row), 'Платформа', 'Площадь, мкм²');

    nexttile;
    bar(platform, data.fmax_mhz);
    formatAxes(titles(row), 'Платформа', 'Расчётная частота, МГц');
end
exportgraphics(fig, fullfile(projectDir, 'fig2.png'), 'Resolution', 150);

function formatAxes(plotTitle, xLabel, yLabel)
    title(plotTitle);
    xlabel(xLabel);
    ylabel(yLabel);
    grid on;
end
