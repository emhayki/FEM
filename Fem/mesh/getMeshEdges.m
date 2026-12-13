
function edge = getMeshEdges(ix, nen)

    switch nen
        case 3
            edge = [ix(1), ix(2), ix(2), ix(3), ix(3), ix(1)];

        case 4  
            edge = [ix(1), ix(2), ix(2), ix(3), ix(3), ix(4), ix(4), ix(1)];

        otherwise
            error('getMeshEdges: Element Type not implemented');
    end

end
