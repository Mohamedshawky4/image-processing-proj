function out_img = Inverse_Fourier_Transform(F_shifted)
    F = ifftshift(F_shifted);
    img_reconstructed = ifft2(F);
    out_img = real(img_reconstructed);
    % Manual normalization [0,1]
    min_val = min(out_img(:));
    max_val = max(out_img(:));
    if max_val > min_val
        out_img = (out_img - min_val) / (max_val - min_val);
    end
    out_img = uint8(out_img * 255);
end