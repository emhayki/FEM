
function [ix1, ix2] = generate3noded(ix)

ix1(1) = ix(1);
ix1(2) = ix(2);
ix1(3) = ix(3);

ix2(1) = ix(3);
ix2(2) = ix(4);
ix2(3) = ix(1);

end


