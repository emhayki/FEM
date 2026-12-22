
function plotMesh(fem, varargin)

    ix = fem.ix; 
     x = fem.x;

    showNodes    = false;
    showElements = false;


    for i = 1:length(varargin)

        if strcmp(varargin{i}, 'nodes')
            showNodes = true;

        elseif strcmp(varargin{i}, 'elements')
            showElements = true;
        end

    end


    patch('Vertices', x, 'Faces', ix, 'FaceColor', 'white', 'EdgeColor', 'black');
    hold on;


    if showNodes
         plot(x(:,1), x(:,2), 'ro');
        for i = 1:size(x, 1)
            text(x(i,1), x(i,2), sprintf('%d', i), 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right', 'Color', 'red', 'Clipping', 'on');
        end
    end



    if showElements
        for i = 1:size(ix, 1)
            centroid = mean(x(ix(i,:), :), 1);
            text(centroid(1), centroid(2), sprintf('%d', i), ...
                 'VerticalAlignment', 'cap', 'HorizontalAlignment', 'center', 'Color', 'blue', 'Clipping', 'on');
        end
    end



   hold off;
    axis equal;

    xRange = range(x(:,1));
    yRange = range(x(:,2));
    maxRange = max(xRange, yRange);
    margin = maxRange * 0.05;
    
    xlim([min(x(:,1)) - margin, max(x(:,1)) + margin]);
    ylim([min(x(:,2)) - margin, max(x(:,2)) + margin]);
end
