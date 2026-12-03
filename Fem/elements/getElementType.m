
function ElementType = getElementType(ndm, nen)

if (nen == 3 || nen == 6)
     
    Type = "Triangle";

elseif (nen == 4 || nen == 8 || nen == 9)
    
     Type = "Quad";

else
     error("getElementType: invalid Type!")

end

ElementType = "Element" + ndm + "D" + nen + "noded" + Type;
 
end