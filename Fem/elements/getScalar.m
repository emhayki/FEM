
function val = getScalar(ndf, nshp, nen, shp, uPtr)

val = uPtr(1) * shp(1);
    for i = 2:nen
        i1 = (i - 1) * ndf  + 1; 
        i2 = (i - 1) * nshp + 1;
       val = val + uPtr(i1) * shp(i2);
    end
    
end
