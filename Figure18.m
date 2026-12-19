% Figure18.m - Figure 18: tripartite response spectrum of El Centro 1940 (NS)
clear; clc; close all;

% --- record: column 1 = time (s), column 2 = acceleration (g) ---
% input is resolved next to this script, not in the MATLAB current folder
d = fileparts(mfilename('fullpath'));
if isempty(d), d = pwd; end
f = fullfile(d, 'elcentro_NS.txt');
if exist(f, 'file') ~= 2
    error('ElCentro:missingInput', ...
        ['Input file not found: %s\n' ...
         'The accelerogram is not distributed with this project.\n' ...
         'Download elcentro_NS.dat from http://www.vibrationdata.com/elcentro.htm\n' ...
         'and save it as elcentro_NS.txt in this folder (see README.md).'], f);
end
data = load(f);
t  = data(:,1);
ag = data(:,2)*386.4;                  % g -> in/s^2

% --- fine internal step: catches peaks between record samples ---
dtn = 0.001;
tn  = (t(1):dtn:t(end))';
pn  = interp1(t, ag, tn);              % linear interpolation of the record

% --- periods (s) and damping ratios, from the figure's legend ---
T    = logspace(log10(0.01), log10(10), 241);
zeta = [0 0.5 1 2 5 10]/100;
Sv   = zeros(numel(T), numel(zeta));

% --- spectra: Nigam-Jennings exact solution for the linear input between
%     samples (Nigam & Jennings 1969), nested loops over T and damping ---
for k = 1:numel(T)                     % outer loop: periods
    w = 2*pi/T(k);
    for j = 1:numel(zeta)              % inner loop: damping ratios
        z  = zeta(j);
        ss = sqrt(1-z^2);  wd = w*ss;
        E  = exp(-z*w*dtn);  sw = sin(wd*dtn);  cw = cos(wd*dtn);
        AA = E*(cw + z/ss*sw);         % free-vibration step solution
        BB = E*sw/wd;
        CC = -E*w^2/wd*sw;
        DD = E*(cw - z/ss*sw);
        H1 = (1-AA)/w^2;               % response to unit step / ramp
        K  = -(dtn*E/(w^2*ss))*(z*sw + ss*cw) ...
             - (E/(w^3*ss))*((2*z^2-1)*sw + 2*z*ss*cw) + 2*z/w^3;
        J  = dtn*H1 - K;
        C0 = H1 - J/dtn;  D0 = J/dtn;  % coefficients of the linear force
        C1 = BB - H1/dtn;  D1 = H1/dtn;
        u = 0; v = 0; umax = 0;        % one history per (T, damping)
        for m = 1:numel(pn)-1
            p0 = -pn(m);  p1 = -pn(m+1);
            un = AA*u + BB*v + C0*p0 + D0*p1;
            vn = CC*u + DD*v + C1*p0 + D1*p1;
            u = un; v = vn;
            umax = max(umax, abs(u));  % checked at every internal step
        end
        Sv(k,j) = w*umax;              % pseudo-velocity (in/s)
    end
end

% --- one figure: tripartite frame of the original Figure 18 (display only) ---
figure(1); clf; hold on; set(gca, 'XScale', 'log', 'YScale', 'log');
set(gcf, 'Position', [120 60 720 720]);

for s = [0.1 0.15 0.2:0.1:0.9 1 1.5 2:9 10 15 20:10:90 100]   % Sv = const (paper set)
    loglog([0.01 10], s*[1 1], '-', 'Color', [.82 .82 .82], 'LineWidth', 0.5);
end
for e = -4:2                                                   % Sv = 2*pi*Sd/T, Sd in inches
    for s = [1 1.5 2 3 4 5 6 7 8 9]
        Sd = s*10^e;
        a1 = max(0.01, 2*pi*Sd/100);  a2 = min(10, 2*pi*Sd/0.1);       % clip to frame
        if a2 > a1
            loglog([a1 a2], 2*pi*Sd./[a1 a2], '-', 'Color', [.82 .82 .82], 'LineWidth', 0.5);
            if any(s == [1 2 4 6 8])                               % scan's label set
                lb = sprintf('%.4g', Sd);  xm = sqrt(a1*a2);  ym = 2*pi*Sd/xm;
                r = 0.011*numel(lb) + 0.02;                      % keep label inside frame
                if xm*10^(-r) >= 0.01 && xm*10^r <= 10 && ym*10^(-r) >= 0.1 && ym*10^r <= 100
                    text(xm, ym, lb, 'Rotation', -45, 'Color', [.45 .45 .45], ...
                        'FontSize', 8, 'HorizontalAlignment', 'center');
                end
            end
        end
    end
end
for e = -4:2                                                   % Sv = Sa*T/(2*pi), Sa in g
    for s = [1 1.5 2 3 4 5 6 7 8 9]
        Sa = s*10^e;
        a1 = max(0.01, 0.1*2*pi/(Sa*386.4));                            % clip to frame
        a2 = min(10, 100*2*pi/(Sa*386.4));
        if a2 > a1
            loglog([a1 a2], Sa*386.4*[a1 a2]/(2*pi), '-', 'Color', [.82 .82 .82], 'LineWidth', 0.5);
            if any(s == [1 2 4 6 8])
                lb = sprintf('%.4g', Sa);  xm = sqrt(a1*a2);  ym = Sa*386.4*xm/(2*pi);
                r = 0.011*numel(lb) + 0.02;                      % keep label inside frame
                if xm*10^(-r) >= 0.01 && xm*10^r <= 10 && ym*10^(-r) >= 0.1 && ym*10^r <= 100
                    text(xm, ym, lb, 'Rotation', 45, 'Color', [.45 .45 .45], ...
                        'FontSize', 8, 'HorizontalAlignment', 'center');
                end
            end
        end
    end
end

loglog(T, Sv, 'k', 'LineWidth', 1.6);   % the six spectra (0.0 ... 10.0 %)

set(gca, 'XTick', [0.01 0.02 0.04 0.06 0.08 0.1 0.2 0.4 0.6 0.8 1 2 4 6 8 10]);
set(gca, 'YTick', [0.1 0.2 0.4 0.6 0.8 1 2 4 6 8 10 20 40 60 80 100]);
set(gca, 'XScale', 'log', 'YScale', 'log', 'XMinorTick', 'on', 'YMinorTick', 'on', 'TickDir', 'out');
axis([0.01 10 0.1 100]); axis square; box off;
loglog([0.01 10 10], [100 100 0.1], 'k-', 'LineWidth', 0.5);     % frame; no top ticks (as in scan)

for yv = [0.1 0.2 0.4 0.6 0.8 1 2 4 6 8 10 20 40 60 80 100]    % right-edge labels (as in scan)
    text(10.08, yv, sprintf('%.4g', yv), 'FontSize', 8, 'VerticalAlignment', 'middle');
end
xlabel('دوره ارتعاش T (sec)');
ylabel('ماکزیمم S_v (in / sec)');
text(0.0092, 0.096, '20% g', 'Rotation', 45, 'Color', [.25 .25 .25], 'FontSize', 8);
text(3.15, 23, {'میرایی','0.0','0.5','1.0','2.0','5.0','10.0'}, 'BackgroundColor', 'w', ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 9);
text(0.5, 0.02, 'شکل ۱۸ - طیف ترکیبی واکنش زلزله', 'Units', 'normalized', ...
    'HorizontalAlignment', 'center');
