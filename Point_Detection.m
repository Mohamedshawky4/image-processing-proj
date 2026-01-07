function out = Point_Detection(img)
    [H, W, L] = size(img);
    if L == 3, img = RGBTOGRAY(img, 1); end
    img = double(img);
    mask = [-1 -1 -1; -1 8 -1; -1 -1 -1];
    out = zeros(H, W);
    padded = padarray(img, [1 1], 'replicate');
    
    for i = 1:H
        for j = 1:W
            sub = padded(i:i+2, j:j+2);
            out(i,j) = sum(sum(sub .* mask));
        end
    end
    out = uint8(abs(out));
end