
function x = transformToCartesian(obj)

    switch obj.type
        case 'CARTESIAN3D'
            x(1) = obj.coor(1);
            x(2) = obj.coor(2);
            x(3) = obj.coor(3);

        case 'CARTESIAN2D'
            x(1) = obj.coor(1);
            x(2) = obj.coor(2);

        case 'CYLINDRICAL'
            x(1) = obj.xc(1) + cos(obj.coor(1)) * obj.coor(2);
            x(2) = obj.xc(2) + sin(obj.coor(1)) * obj.coor(2);
            x(3) = obj.coor(3);

        case 'POLAR'
            x(1) = obj.xc(1) + cos(obj.coor(1)) * obj.coor(2);
            x(2) = obj.xc(2) + sin(obj.coor(1)) * obj.coor(2);
           

        case 'SPHERICAL'
            x(1) = obj.xc(1) + cos(obj.coor(2)) * sin(obj.coor(3)) * obj.coor(1);
            x(2) = obj.xc(2) + sin(obj.coor(2)) * sin(obj.coor(3)) * obj.coor(1);
            x(3) = obj.xc(3) + cos(obj.coor(3)) * obj.coor(1);
    end

end
