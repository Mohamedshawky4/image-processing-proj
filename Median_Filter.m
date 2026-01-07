function out = Median_Filter(img, m, n)
    [H, W, L] = size(img);
    img_double = double(img);
    out = zeros(H, W, L); 
    ph = floor(m/2); pw = floor(n/2);
    
    % Manual replicate padding
    padded = zeros(H + 2*ph, W + 2*pw, L);
    for k = 1:L
        % Copy center
        padded(ph+1:ph+H, pw+1:pw+W, k) = img_double(:,:,k);
        % Replicate edges
        for i = 1:ph
            padded(i, pw+1:pw+W, k) = img_double(1, :, k);
            padded(ph+H+i, pw+1:pw+W, k) = img_double(H, :, k);
        end
        for j = 1:pw
            padded(ph+1:ph+H, j, k) = img_double(:, 1, k);
            padded(ph+1:ph+H, pw+W+j, k) = img_double(:, W, k);
        end
        % Replicate corners
        for i = 1:ph
            for j = 1:pw
                padded(i, j, k) = img_double(1, 1, k);
                padded(i, pw+W+j, k) = img_double(1, W, k);
                padded(ph+H+i, j, k) = img_double(H, 1, k);
                padded(ph+H+i, pw+W+j, k) = img_double(H, W, k);
            end
        end
    end
    
    for k = 1:L 
        for i = 1:H
            for j = 1:W
                sub = padded(i:i+m-1, j:j+n-1, k);              
                vector_sub = sub(:);               
                sorted_sub = sort(vector_sub);               
                median_idx = ceil(length(sorted_sub) / 2);
                out(i,j,k) = sorted_sub(median_idx);
            end
        end
    end
    out = uint8(out);
end