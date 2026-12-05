
function vec = getVector(ndm, ndf, nen, nshp, uPtr, shp)
   
      nst = nen * ndf;
      er2 = ndf:ndf:length(uPtr);
     idx2 = true(1, nst);
idx2(er2) = false;  
     idx2 = find(idx2); 
  
    vec = shp(1,:) * reshape(uPtr(idx2), [ndm, nen])';

end

