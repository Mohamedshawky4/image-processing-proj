function out = Region_Filling(img, seed_r, seed_c)
    % img: Binary image (0 or 1)
    % seed_r, seed_c: Starting point inside the region
    
    [H, W, L] = size(img);
    if L > 1
        % Manual Gray to Binary (Simple threshold)
        gray = (double(img(:,:,1)) + double(img(:,:,2)) + double(img(:,:,3))) / 3;
        img_bin = gray > 128;
    else
        img_bin = img > 0.5;
    end
    
    A_c = ~img_bin; % Complement of the boundary
    X = false(H, W);
    X(seed_r, seed_c) = true; % Initial seed
    
    % Mask for dilation (4-connectivity or 8-connectivity)
    % Using 4-connectivity
    mask = [0 1 0; 1 1 1; 0 1 0];
    
    last_X = X;
    while true
        % Manual Dilation: X_k = (X_{k-1} (+) B)
        dilated = false(H, W);
        for i = 2:H-1
            for j = 2:W-1
                if X(i,j)
                    dilated(i-1:i+1, j-1:j+1) = dilated(i-1:i+1, j-1:j+1) | mask;
                end
            end
        end
        
        % Intersection: X_k = dilated & A_c
        X = dilated & A_c;
        
        if all(all(X == last_X))
            break;
        end
        last_X = X;
    end
    
    % The result is the filled region unioned with the boundary
    out = X | img_bin;
    out = uint8(out * 255);
end
