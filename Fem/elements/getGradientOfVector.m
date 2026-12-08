
function grad = getGradientOfVector(nen, ndm, ndf, nshp, shp, uPtr)
  
       nst = nen * ndf;
       er2 = ndf:ndf:length(uPtr);
      idx2 = true(1, nst);
 idx2(er2) = false;  
      idx2 = find(idx2); 

    grad = shp(2:end,:) * reshape(uPtr(idx2), ndm, [])';
    grad = grad';
end