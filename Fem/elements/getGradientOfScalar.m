

function grad = getGradientOfScalar(ndf, nshp, ndm, nen, shp, uPtr)

grad = uPtr(1:ndf:( nen * ndf))  * shp(2:end,:)';

end

