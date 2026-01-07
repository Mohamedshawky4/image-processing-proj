function out = Mean_Filter(img, m, n)
    [H, W, L] = size(img);
    img_double = double(img);
    
    out = zeros(H, W, L);
    ph = floor(m/2); 
    pw = floor(n/2);
    padded_img = padarray(img_double, [ph pw], 'replicate');
    
    mask = ones(m, n) / (m * n);
    
    for k = 1:L 
        for i = 1:H
            for j = 1:W
                sub_img = padded_img(i : i+m-1, j : j+n-1, k);
                out(i, j, k) = sum(sum(sub_img .* mask));
            end
        end
    end    
    out = uint8(out);
end