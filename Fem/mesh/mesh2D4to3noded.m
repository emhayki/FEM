
function obj = mesh2D4to3noded(obj)

 numel = obj.numel;
 numnp = obj.numnp;
    ix = obj.ix;

 if(obj.nen ~= 4)
     error("mesh2D4to3noded: only for meshes of 4 noded quads!");
 end

k = 1; 

for i = 1:numel

    [x1, x2] = generate3noded(ix(i,:)); 

    aux(k:k+1, :) = [x1; x2]; 

    k = k + 2;
end

obj.ix = aux; 
obj.numel = size(aux,1);
obj.nen = 3;
end
