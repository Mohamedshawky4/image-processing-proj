function out = Opening_Filter(img)
    
    [H, W, L] = size(img);
    
    if L == 3
        % Manual RGB to Gray
        img_double = double(img) / 255;
        img_grey = (img_double(:,:,1) + img_double(:,:,2) + img_double(:,:,3)) / 3;
    else
        img_grey = double(img) / 255;
    end

    img_binary = zeros(H, W);
    for i = 1:H
        for j = 1:W
            if img_grey(i, j) >= 0.5
                img_binary(i, j) = 1; % ????
            else
                img_binary(i, j) = 0; % ????
            end
        end
    end
    se = [1 1 1; 1 1 1; 1 1 1]; 
    se_size = 3;
    padding = floor(se_size / 2); 
    
    eroded = zeros(H, W);
    out = zeros(H, W);
    for i = 1 + padding : H - padding
        for j = 1 + padding : W - padding
            
            neighborhood = img_binary(i - padding : i + padding, j - padding : j + padding);
            if all(neighborhood(:) == se(:)) 
                eroded(i, j) = 1;
            else
                eroded(i, j) = 0;
            end
        end
    end
    for i = 1 + padding : H - padding
        for j = 1 + padding : W - padding
            
            neighborhood = eroded(i - padding : i + padding, j - padding : j + padding);
            if any(neighborhood(:) == 1)
                out(i, j) = 1;
            else
                out(i, j) = 0;
            end
        end
    end    
end