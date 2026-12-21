
function bndNodeToNode = ComputeBoundaryData2D(obj)

    numnp = obj.numnp;
    numel = obj.numel;
      tmp = cell(1, numnp);


for elemIndex = 1:numel

    edge = getMeshEdges(obj.ix(elemIndex, :), obj.nen);

    for i = 1:2:length(edge)

       n1 = edge(i);
       n2 = edge(i + 1);

        if ~isempty(tmp{n2}) && any(tmp{n2} == n1)
            tmp{n2}(tmp{n2} == n1) = [];
        else
            tmp{n1}(end+1) = n2;
        end

    end
end


bndNodeToNode = cell(size(tmp));
for i = 1:numnp
    for j = 1:length(tmp{i})
         bndNodeToNode{i} = [ bndNodeToNode{i}, tmp{i}(j)];
         bndNodeToNode{tmp{i}(j)} = [ bndNodeToNode{tmp{i}(j)}, i];
    end
end

end
