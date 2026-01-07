function out = Line_Detection(img, direction)
    [H, W, L] = size(img);
    if L == 3, img = RGBTOGRAY(img, 1); end
    img = double(img);
    out = zeros(H, W);
    
    switch direction
        case 1 % Horizontal
            mask = [-1 -1 -1; 2 2 2; -1 -1 -1];
        case 2 % Vertical
            mask = [-1 2 -1; -1 2 -1; -1 2 -1];
        case 3 % Diagonal Left (DL)
            mask = [-1 -1 2; -1 2 -1; 2 -1 -1];
        case 4 % Diagonal Right (DR)
            mask = [2 -1 -1; -1 2 -1; -1 -1 2];
    end
    
    % Manual replicate padding
    padded = zeros(H+2, W+2);
    padded(2:H+1, 2:W+1) = img;
    padded(1, 2:W+1) = img(1, :);
    padded(H+2, 2:W+1) = img(H, :);
    padded(2:H+1, 1) = img(:, 1);
    padded(2:H+1, W+2) = img(:, W);
    padded(1, 1) = img(1, 1); padded(1, W+2) = img(1, W);
    padded(H+2, 1) = img(H, 1); padded(H+2, W+2) = img(H, W);
    
    for i = 1:H
        for j = 1:W
            sub = padded(i:i+2, j:j+2);
            out(i,j) = sum(sum(sub .* mask));
        end
    end
    out = uint8(abs(out)); 
end