function out = Gamma_Correction(img, gamma)
    
    img_double = double(img) / 255;
    out_double = img_double .^ gamma;
    
    
    out = uint8(out_double * 255);
end