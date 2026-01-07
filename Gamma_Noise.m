function new_img = Gamma_Noise(img, a, b, perc)
    [H, W, L] = size(img);
    new_img = double(img);
    
    num_affected = round((perc / 100) * H * W);
    
    for k = 1:L
        for i = 1:num_affected
            % Generate Gamma random variable using multiple exponentials
            % X = - (1/a) * sum(log(rand(b,1)))
            gamma_val = 0;
            for j = 1:b
                gamma_val = gamma_val - (1/a) * log(rand());
            end
            
            r = ceil(rand() * H);
            c = ceil(rand() * W);
            new_img(r, c, k) = new_img(r, c, k) + gamma_val * 255;
        end
        
        % Normalize channel
        plane = new_img(:,:,k);
        min_v = min(min(plane));
        max_v = max(max(plane));
        if max_v > min_v
            new_img(:,:,k) = (plane - min_v) / (max_v - min_v) * 255;
        end
    end
    
    new_img = uint8(new_img);
end
