function [final_image, filter_mask] = ApplyFreqFilter(img, type, D0)
    [rows, cols, L] = size(img);
    img_double = double(img);
    
    final_image = zeros(rows, cols, L);
    filter_mask = zeros(rows, cols);
    
    center_x = round(rows / 2);
    center_y = round(cols / 2);

    % Pre-compute filter mask (same for all channels)
    for u = 1:rows
        for v = 1:cols
            D = sqrt((u - center_x)^2 + (v - center_y)^2);
            if strcmp(type, 'low')
                if D <= D0
                    filter_mask(u, v) = 1;
                else
                    filter_mask(u, v) = 0;
                end
            elseif strcmp(type, 'high')
                if D <= D0
                    filter_mask(u, v) = 0;
                else
                    filter_mask(u, v) = 1;
                end
            end
        end
    end

    for k = 1:L
        fimage = fft2(img_double(:,:,k));
        fimage_shifted = fftshift(fimage);
        
        filtered_fimage = fimage_shifted .* filter_mask;
        inverse_shifted = ifftshift(filtered_fimage);
        reconstructed_image = ifft2(inverse_shifted);
        
        plane = abs(reconstructed_image);
        
        % Manual normalization to 0-1
        min_v = min(min(plane));
        max_v = max(max(plane));
        if max_v > min_v
            final_image(:,:,k) = (plane - min_v) / (max_v - min_v);
        else
            final_image(:,:,k) = plane;
        end
    end
end