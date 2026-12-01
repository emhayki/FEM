
function [xi, wgp] = Element2D4nodedQuad_getGaussPoints(ngp, Flag)


if (exist('Flag','var') == 0); Flag = 1; end

    switch Flag 
    
        case 1
            [xi, wgp] = getPoints2DQuad(ngp);
    
        case 2
            [xi, wgp] = getPoints2DQuad2(ngp);
    
        otherwise
                error("Element2D4nodedQuad::getGaussPoints: invalid parameters!")
    end

end