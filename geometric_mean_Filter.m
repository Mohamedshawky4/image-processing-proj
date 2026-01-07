function [ out ] = geometric_mean_Filter( img, mh, mw )
    [h, w] = size(img);
    out = zeros(h, w);
    ph = floor(mh/2);
    pw = floor(mw/2);
    
    % Manual replicate padding
    padded = zeros(h + 2*ph, w + 2*pw);
    padded(ph+1:ph+h, pw+1:pw+w) = img;
    for i = 1:ph
        padded(i, pw+1:pw+w) = img(1, :);
        padded(ph+h+i, pw+1:pw+w) = img(h, :);
    end
    for j = 1:pw
        padded(ph+1:ph+h, j) = img(:, 1);
        padded(ph+1:ph+h, pw+w+j) = img(:, w);
    end
    for i = 1:ph
        for j = 1:pw
            padded(i, j) = img(1, 1);
            padded(i, pw+w+j) = img(1, w);
            padded(ph+h+i, j) = img(h, 1);
            padded(ph+h+i, pw+w+j) = img(h, w);
        end
    end
    
    out = double(out);
    img = double(padded);
    
    subImg = zeros(mh, mw);
    
    for i = 1:h
        for j = 1:w
            
            for x = 1:mh
                for y = 1:mw  
                    subImg(x, y) = img(i+x-1, j+y-1);
                end
            end
            product_val = prod(subImg(:)); 
            out(i, j) = product_val ^ (1 / (mh * mw));
            
        end
    end
    out = uint8(out);
end