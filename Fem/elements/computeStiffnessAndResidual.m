

function [s, p] = computeStiffnessAndResidual(ngp, ndm, nen, xl, ul, g, vmsh, rho, mu, duFact, iFact, dt, linear, ElementType)

     v = vmsh;
   cdu = 1; 
 kappa = 1;
steady = 0;

if(steady && linear)
    error("computeStiffnessAndResidual: steady & linear is impossible!");
end

  ndf = ndm + 1;
  nst = nen * ndf;
 nshp = ndm + 1;
nstu2 = nst + nst + 1;
  shp = zeros(ndf,nen);

GaussPoints = ElementType + '_getGaussPoints';
  [xi, wgp] = feval(GaussPoints, 1);

BasisFuncs = ElementType + '_getBasisFuncs';
  [shp, ~] = feval(BasisFuncs, ndf, nen, xi, wgp(1), xl, shp);

shpc = zeros(1,nen);
   p = zeros(ndf,nen);
   s = zeros(nst,nst);   
  un = zeros(1,ndm);
pdof = ndm;  udof = 0;
%    g = [0.,-1.,0.];

   characteristicSize = ElementType + '_characteristicSize'; 
   h = feval(characteristicSize, xl);


if(linear)
    uc = getVector(ndm, ndf, nen, nshp, ul(nstu2:end), shp);
else
    uc = getVector(ndm, ndf, nen, nshp, ul, shp);
  shpc = shp(end,:);
end

%============== loop over Gauss points ==============%
[xi, wgp] = feval(GaussPoints, ngp);

for l = 1:ngp

[shp, dv] = feval(BasisFuncs, ndf, nen, xi((ndm*(l-1) + 1):end), wgp(l), xl, shp);

%================ compute local dofs ================%
 u = getVector(ndm, ndf, nen, nshp, ul, shp);
gu = getGradientOfVector(nen, ndm, ndf, nshp, shp, ul);

if(linear)
     du = getVector(ndm, ndf, nen, nshp,  ul((nstu2 + nst):end), shp);
     un = getVector(ndm, ndf, nen, nshp,  ul(nstu2:end), shp);
    gun = getGradientOfVector(nen, ndm, ndf, nshp, shp, ul(nstu2:end));
  press = getScalar(ndf, nshp, nen, shp, ul((nst+ndm+1):end));
     gp = getGradientOfScalar(ndf, nshp, ndm, nen, shp, ul((nst+ndm+1):end));

 [s, p] = fluidInertia( p, s, shp, dv, ndm, ndf, nen, nshp, du, rho, duFact);
 [s, p] = fluidConvectionLinear(p, s, shp, dv, ndm, ndf, nen, nshp, u, un, gu, gun, v, rho, 0);
 [s, p] = fluidStabilisationLinear(p, s, shp, dv, ndm, ndf, nen, nshp, du, u, un, uc, shpc, gu, gun, press, gp, v, rho, mu, g, h, dt, kappa, duFact, 0, ndm);

else

  press = getScalar(ndf, nshp, nen, shp, ul((ndm+1):end));
     gp = getGradientOfScalar(ndf, nshp, ndm, nen, shp, ul((ndm+1):end));
 [s, p] = fluidConvection(p, s, shp, dv, ndm, ndf, nen, nshp, u, gu, v, rho, 0);
 [s, p] = fluidStabilisation( p, s, shp, dv, ndm, ndf, nen, nshp, du, u, uc, shpc, gu, press, gp, v, rho, mu, g,  h, dt, kappa, duFact, steady, 0, ndm);

end
  [s, p] = fluidGravity(p, s, shp, dv, ndm, ndf, nen, nshp, rho, g);
  [s, p] = fluidIncompressibility(p, s, shp,  dv, ndm,  ndf,  nen,  nshp, press, gu,  rho, udof,  pdof);
  [s, p] = fluidDiffusion(p, s, shp,  dv, ndm,  ndf,  nen,  nshp, gu,  mu, udof);
end

end