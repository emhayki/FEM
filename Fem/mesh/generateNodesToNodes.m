
function n2n = generateNodesToNodes(obj)

 ix = obj.ix;
numNodes = max(ix(:));
 
n2n = cell(numNodes, 1);

for elem = 1:size(ix, 1)
    for n = 1:size(ix, 2)
        currentNode = ix(elem, n);
        n2n{currentNode} = unique([n2n{currentNode}, ix(elem, ix(elem, :) ~= currentNode)]);
    end
end

end
