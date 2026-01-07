function out = Roberts_Filter(img)
    [H, W, L] = size(img);
    if L == 3
        % Manual RGB to Gray
        img_gray = (double(img(:,:,1)) + double(img(:,:,2)) + double(img(:,:,3))) / 3;
    else
        img_gray = double(img);
    end
    
    mask1 = [1 0; 0 -1];
    mask2 = [0 1; -1 0];
    
    out = zeros(H, W);
    % Roberts uses 2x2 masks, so we loop up to H-1 and W-1
    for i = 1:H-1
        for j = 1:W-1
            sub = img_gray(i:i+1, j:j+1);
            g1 = sum(sum(sub .* mask1));
            g2 = sum(sum(sub .* mask2));
            out(i,j) = sqrt(g1^2 + g2^2);
        end
    end
    
    % Normalize
    min_val = min(min(out));
    max_val = max(max(out));
    if max_val > min_val
        out = (out - min_val) / (max_val - min_val) * 255;
    end
    out = uint8(out);
end
