function diwali()
    % Diwali Fireworks Animation by Stronger_AI
    % Works in both MATLAB and GNU Octave

    clf                      % Clear current figure
    shg                      % Bring the figure to front
    set(gcf, 'Color', 'k');  % Black background
    set(gcf, 'MenuBar', 'none', 'ToolBar', 'none');
    set(gcf, 'Units', 'normalized', 'Position', [0 0 1 1]); % Full screen

    hold on
    axis equal
    axis off
    rmax = 0.5;
    xlim([-rmax, 2+rmax])
    ylim([-rmax, 2+rmax])

    colors = {'r','y','g','c','m','b','w'};
    n_fireworks = 10;

    for i = 1:n_fireworks
        % Random center of explosion
        x0 = 2*rand;
        y0 = 2*rand;
        color = colors{randi(numel(colors))};

        % Draw expanding firework
        for r = linspace(0, rmax, 15)
            t = linspace(0, 2*pi, 30);
            x = x0 + r*cos(t);
            y = y0 + r*sin(t);
            plot(x, y, '.', 'Color', color, 'MarkerSize', 10)
            pause(0.05)
        end

        % Small sparkle effect
        for k = 1:10
            scatter(x0 + 1.6*(rand-0.5), y0 + 1.6*(rand-0.5), 25, rand(1,3), 'filled');
            pause(0.02)
        end

        % Clear for next explosion
        pause(0.2)
        cla
    end

    % Final message
    text(1, 1, 'HAPPY DIWALI', ...
        'Color', [1 0.84 0], 'FontSize', 50, 'FontWeight', 'bold', ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');

    shg;  % Bring to front (like MATLAB 'show graph' command)
    pause(5)
    close
end

