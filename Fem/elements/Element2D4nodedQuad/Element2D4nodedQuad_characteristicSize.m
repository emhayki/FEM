
function h = Element2D4nodedQuad_characteristicSize(xl)

areaTriangle1 = 0.5 * abs(xl(1)*(xl(4) - xl(6)) + xl(3)*(xl(6) - xl(2)) + xl(5)*(xl(2) - xl(4)));
areaTriangle2 = 0.5 * abs(xl(5)*(xl(8) - xl(2)) + xl(7)*(xl(2) - xl(6)) + xl(1)*(xl(6) - xl(8)));

areaQuad = areaTriangle1 + areaTriangle2;

h = sqrt(areaQuad);

end
