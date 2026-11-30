
function [shp, dv] = Element2D4nodedQuad_getBasisFuncs(ndf, nen, xi, wgp, xl, shp)

[shp, dv] = Element2D4nodedQuad_evalBasisFuncs(xi, xl, shp);

dv = dv * wgp;

end