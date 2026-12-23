
function orderedElements = findElementOrder(elements, nodeCoords)

  numElements = size(elements, 1);
    centroids = zeros(numElements, 2);
    
    for i = 1:numElements
        elementNodes = elements(i, :);
        xMean = mean(nodeCoords(elementNodes, 1));
        yMean = mean(nodeCoords(elementNodes, 2));
        centroids(i, :) = [xMean, yMean];
    end
    
         [~, sortOrder] = sortrows(centroids, [2, 1]);
    elementsSortedByRow = elements(sortOrder, :);
   centroidsSortedByRow = centroids(sortOrder, :);
    
    uniqueY = unique(centroidsSortedByRow(:, 2));
    orderedElements = [];
    
    for i = 1:length(uniqueY)
        
           rowIndices = find(centroidsSortedByRow(:, 2) == uniqueY(i));
        elementsInRow = elementsSortedByRow(rowIndices, :);
        
        [~, rowSortOrder] = sort(centroidsSortedByRow(rowIndices, 1));
        
        if mod(i, 2) == 0
            rowSortOrder = rowSortOrder(end:-1:1);
        end
        
        orderedElements = [orderedElements; elementsInRow(rowSortOrder, :)];
    end
end
