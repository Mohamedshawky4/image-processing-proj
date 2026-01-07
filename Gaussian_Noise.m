function new_img = Gaussian_Noise(img, m, sig, perc)
    [H, W, L] = size(img);
    new_img = double(img);
    u = m; % Mean
    v = sig^2; % Variance
    
    num_affected = round((perc / 100) * H * W);
    
    for k = 1:L
        for i = 1:num_affected
            % Box-Muller transform for Gaussian random numbers
            r1 = rand();
            r2 = rand();
            g_val = sqrt(-2 * log(r1)) * cos(2 * pi * r2);
            noise = u + sqrt(v) * g_val;
            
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

