function [B] = max_filter(img)
M=3;
N=3;

% Manual replicate padding
[h, w, l] = size(img);
padded = zeros(h+2, w+2, l);
for k = 1:l
    % Copy center
    padded(2:h+1, 2:w+1, k) = img(:,:,k);
    % Replicate edges
    padded(1, 2:w+1, k) = img(1, :, k);
    padded(h+2, 2:w+1, k) = img(h, :, k);
    padded(2:h+1, 1, k) = img(:, 1, k);
    padded(2:h+1, w+2, k) = img(:, w, k);
    % Replicate corners
    padded(1, 1, k) = img(1, 1, k);
    padded(1, w+2, k) = img(1, w, k);
    padded(h+2, 1, k) = img(h, 1, k);
    padded(h+2, w+2, k) = img(h, w, k);
end

[h, w, l] = size(padded);
B = zeros(h, w, l);
if l==1
 for i = 2:h-1
    for j = 2:w-1
        temp = padded(i-1:i+1,j-1:j+1);
        % Manual max
        max_val = temp(1);
        for idx = 1:numel(temp)
            if temp(idx) > max_val
                max_val = temp(idx);
            end
        end
        B(i,j) = max_val;    
    end
 end

 B = uint8(B);
else
  for k=1:l
   for i = 2:h-1
    for j = 2:w-1
        temp = padded(i-1:i+1,j-1:j+1,k);
        % Manual max
        max_val = temp(1);
        for idx = 1:numel(temp)
            if temp(idx) > max_val
                max_val = temp(idx);
            end
        end
        B(i,j,k) = max_val;
  end
    end
  end
B = uint8(B);
end