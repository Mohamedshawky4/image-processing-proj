function out = MidPoint_Filter(img, m, n)
    [H, W, L] = size(img);
    img = double(img);
    out = zeros(H, W, L);
    ph = floor(m/2); pw = floor(n/2);
    
    % Manual replicate padding
    padded = zeros(H + 2*ph, W + 2*pw, L);
    for k = 1:L
        padded(ph+1:ph+H, pw+1:pw+W, k) = img(:,:,k);
        for i = 1:ph
            padded(i, pw+1:pw+W, k) = img(1, :, k);
            padded(ph+H+i, pw+1:pw+W, k) = img(H, :, k);
        end
        for j = 1:pw
            padded(ph+1:ph+H, j, k) = img(:, 1, k);
            padded(ph+1:ph+H, pw+W+j, k) = img(:, W, k);
        end
        for i = 1:ph
            for j = 1:pw
                padded(i, j, k) = img(1, 1, k);
                padded(i, pw+W+j, k) = img(1, W, k);
                padded(ph+H+i, j, k) = img(H, 1, k);
                padded(ph+H+i, pw+W+j, k) = img(H, W, k);
            end
        end
    end
    
    for k = 1:L
        for i = 1:H
            for j = 1:W
                sub = padded(i:i+m-1, j:j+n-1, k);
                % Manual min and max
                min_val = sub(1);
                max_val = sub(1);
                for idx = 1:numel(sub)
                    if sub(idx) < min_val
                        min_val = sub(idx);
                    end
                    if sub(idx) > max_val
                        max_val = sub(idx);
                    end
                end
                out(i,j,k) = (max_val + min_val) / 2;
            end
        end
    end
    out = uint8(out);
end