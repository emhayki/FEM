
function [shp, jac] = computeShapeFunc2DAux(shp, jac, dshp, xl, nen)

 Jmtx = zeros(2, 2);

for i = 1:2
    for j = 1:2
        for k = 1:nen
            Jmtx(i, j) = Jmtx(i, j) + dshp(2*k-1+j-1) * xl(2*k-1+i-1);
        end
    end
end

  jac = det(Jmtx);
iJmtx = inv(Jmtx);

for j = 1:2
    for k = 1:nen
        shp(j+1,k) = dshp(2*k-1) * iJmtx(1, j) + dshp(2*k) * iJmtx(2, j);
    end
end

end
