function new_img = Exponential_Noise(img, a, perc)
    [H, W, L] = size(img);
    new_img = double(img);
    
    num_affected = round((perc / 100) * H * W);
    
    for k = 1:L
        for i = 1:num_affected
            % Generate exponential random variable
            % X = -1/a * log(1-rand())
            noise = - (1/a) * log(1 - rand());
            
            r = ceil(rand() * H);
            c = ceil(rand() * W);
            new_img(r, c, k) = new_img(r, c, k) + noise * 255;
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
