
function elem = getFromCartesian(elem, x)


    switch elem.type
        case 'CARTESIAN3D'
            elem.coor = x(1:3); 

        case 'CARTESIAN2D'
            elem.coor = x(1:2); 

        case 'POLAR'
            dx = x(1) - elem.xc(1);
            dy = x(2) - elem.xc(2);
            elem.coor = [atan2(dy, dx), sqrt(dx^2 + dy^2)];

        case 'SPHERICAL'
            dx = x(1) - elem.xc(1);
            dy = x(2) - elem.xc(2);
            dz = x(3) - elem.xc(3);
            elem.coor = [sqrt(dx^2 + dy^2 + dz^2), atan2(dy, dx), atan2(sqrt(dx^2 + dy^2), dz)];
    end
end
