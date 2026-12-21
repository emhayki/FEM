
function n2e = generateNodesToElements(obj)

    ix    = obj.ix;
    nen   = obj.nen;
    numnp = obj.numnp;

    n2e = cell(numnp, 1);


    for i = 1:size(ix,1)
        elem = ix(i,:);

        for j = 1:nen
            nodeIndex = elem(j);

            if isempty(n2e{nodeIndex})
                n2e{nodeIndex} = {elem};
            else
                n2e{nodeIndex}{end+1} = elem;
            end

        end
        
    end

    
end
