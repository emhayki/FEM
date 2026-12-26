
function obj = setCoordinateSystem(obj, node, t, xx)

    numnp = obj.numnp; 


    if (isempty(obj.coorSystem) || numel(obj.coorSystem) < numnp)

        
        obj.coorSystem = repmat(struct('type', '', 'xc', xx, 'coor', []), numnp, 1); 


        if obj.ndm == 2

            for i = 1:numnp
                obj.coorSystem(i).type = 'CARTESIAN2D';
            end

        elseif obj.ndm == 3
            for i = 1:numnp
                obj.coorSystem(i).type = 'CARTESIAN3D';
            end
        end

        for i = 1:numnp
            obj.coorSystem(i) = getFromCartesian(obj.coorSystem(i),obj.x(i,:)); 
        end
    end


    for i = 1:numel(node)
        

        if ~isempty(xx)
            for j = 1:obj.ndm
                obj.coorSystem(node(i)).xc(j) = xx(j);
            end
        end

        obj.coorSystem(node(i)) = getFromCartesian(obj.coorSystem(i),obj.x(node(i),:));

        obj.coorSystem(node(i)).type = t;

    end

end
