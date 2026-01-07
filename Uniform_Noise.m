function new_img = Uniform_Noise(img, a, b, perc)
    [H, W, L] = size(img);
    new_img = double(img);

    
    num_affected = round((perc / 100) * H * W);
    
    for k = 1:L
        for i = 1:num_affected
            r = ceil(rand() * H);
            c = ceil(rand() * W);
            noise = a + (b - a) * rand();
            new_img(r, c, k) = new_img(r, c, k) + noise;
        end
        
        % Normalize channel manually
        plane = new_img(:,:,k);
        min_v = min(min(plane));
        max_v = max(max(plane));
        if max_v > min_v
            new_img(:,:,k) = (plane - min_v) / (max_v - min_v) * 255;
        end
    end
    
    new_img = uint8(new_img);
end
