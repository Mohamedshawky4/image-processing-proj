# 📚 MATLAB Image Processing Filters - Complete Guide

## Table of Contents
- [Lab 3: Basic Conversions](#lab-3-basic-conversions)
- [Lab 4: Point Operations](#lab-4-point-operations)
- [Lab 5: Transformations](#lab-5-transformations)
- [Lab 6: Spatial Filters & Edge Detection](#lab-6-spatial-filters--edge-detection)
- [Lab 7: Frequency Domain](#lab-7-frequency-domain)
- [Lab 8: Advanced Frequency Filters](#lab-8-advanced-frequency-filters)
- [Lab 9: Noise Models](#lab-9-noise-models)
- [Lab 10: Morphological Operations](#lab-10-morphological-operations)
- [Bonus: Adaptive Filter](#bonus-adaptive-filter)

---

## Lab 3: Basic Conversions

### 1. **Rgb2Gray** - RGB to Grayscale Conversion
**What it does:** Converts a color (RGB) image to grayscale using different methods.

**Options:**
- Option 1: Average method `(R + G + B) / 3`
- Option 2: Weighted method `0.2*R + 0.4*G + 0.4*B`
- Option 3: Red channel only
- Option 4: Green channel only
- Option 5: Blue channel only

**When to use:** When you need to simplify color images for processing or analysis.

**Example:** Converting a color photo to black and white.

---

### 2. **Gray2Binary** - Grayscale to Binary Conversion
**What it does:** Converts a grayscale image to binary (black and white only) using Otsu's automatic thresholding method.

**How it works:** Automatically finds the optimal threshold that separates foreground from background.

**When to use:** Object detection, segmentation, preparing images for morphological operations.

**Example:** Extracting text from a scanned document.

---

### 3. **RGB2Binary** - RGB to Binary Conversion
**What it does:** Converts a color image directly to binary using a user-specified threshold.

**Parameters:** Threshold value (0-255)

**When to use:** When you know the appropriate threshold value for your image.

**Example:** Creating a mask from a color image.

---

## Lab 4: Point Operations

### 4. **Brightness** - Adjust Image Brightness
**What it does:** Increases or decreases the brightness of an image by adding/subtracting a constant value to all pixels.

**Parameters:** Brightness offset (positive = brighter, negative = darker)  

**When to use:** Correcting underexposed or overexposed images.

**Example:** Brightening a dark photo by adding 50 to all pixel values.

---

### 5. **Negative** - Image Negative
**What it does:** Inverts the image colors (like a photographic negative).

**How it works:** Subtracts each pixel value from the maximum value (255 for uint8).

**When to use:** Enhancing white or gray details in dark regions, medical imaging.

**Example:** Making dark features appear bright for better visibility.

---

### 6. **Histogram (Gray)** - Grayscale Histogram
**What it does:** Displays the distribution of pixel intensity values in a grayscale image.

**What you see:** A bar chart showing how many pixels have each intensity value (0-255).

**When to use:** Analyzing image contrast, brightness distribution, preparing for equalization.

**Example:** Checking if an image is too dark (histogram skewed left) or too bright (skewed right).

---

### 7. **Histogram (RGB)** - RGB Histogram
**What it does:** Displays separate histograms for Red, Green, and Blue channels.

**What you see:** Three overlaid histograms showing the distribution of each color channel.

**When to use:** Analyzing color balance, detecting color casts.

**Example:** Identifying if an image has a blue tint (blue histogram shifted right).

---

### 8. **Contrast Stretching** - Contrast Enhancement
**What it does:** Expands the range of intensity values to improve contrast.

**Parameters:** 
- r_min, r_max: Input range
- s_min, s_max: Output range

**When to use:** Images with poor contrast (all pixels in a narrow range).

**Example:** Making a washed-out image more vivid.

---

## Lab 5: Transformations

### 9. **LOG Transform** - Logarithmic Transformation
**What it does:** Compresses the dynamic range, making dark areas brighter while keeping bright areas similar.

**Formula:** `s = c * log(1 + r)`

**When to use:** Enhancing details in dark regions, displaying Fourier spectra.

**Example:** Revealing details in shadows of a backlit photo.

---

### 10. **Gamma Correction** - Power-Law Transformation
**What it does:** Adjusts image brightness using a power function.

**Parameters:** Gamma value
- γ < 1: Brightens image (expands dark values)
- γ = 1: No change
- γ > 1: Darkens image (compresses dark values)

**When to use:** Correcting display gamma, adjusting midtones.

**Example:** Using γ=0.5 to brighten a dark image without overexposing highlights.

---

### 11. **Histogram Equalization** - Automatic Contrast Enhancement
**What it does:** Redistributes pixel intensities to achieve a uniform histogram, maximizing contrast.

**How it works:** Maps input intensities to output values based on cumulative distribution.

**When to use:** Images with poor contrast, medical imaging, satellite imagery.

**Example:** Enhancing details in both shadows and highlights simultaneously.

---

### 12. **Correlation** - Correlation Filter
**What it does:** Applies a custom mask/kernel to the image using correlation operation.

**Parameters:** User-defined mask (e.g., `[1 1 1; 1 1 1; 1 1 1]/9` for averaging)

**When to use:** Custom filtering operations, template matching.

**Example:** Applying a custom edge detection or smoothing kernel.

---

## Lab 6: Spatial Filters & Edge Detection

### 13. **Mean Filter** - Averaging Filter
**What it does:** Replaces each pixel with the average of its neighbors, reducing noise.

**Parameters:** Window size (m × n)

**When to use:** Reducing random noise, smoothing images.

**Example:** Removing sensor noise from a digital photo.

**Trade-off:** Reduces noise but also blurs edges.

---

### 14. **Weight Filter** - Weighted Average Filter
**What it does:** Similar to mean filter but gives more weight to the center pixel.

**Fixed mask:** 
```
[1 2 1]
[2 4 2] / 16
[1 2 1]
```

**When to use:** Smoothing while preserving edges better than mean filter.

**Example:** Gentle noise reduction with less blurring.

---

### 15. **Point Detection** - Isolated Point Detection
**What it does:** Detects isolated bright or dark points in an image.

**Mask used:**
```
[-1 -1 -1]
[-1  8 -1]
[-1 -1 -1]
```

**When to use:** Finding small features, defect detection.

**Example:** Detecting stars in astronomical images, finding scratches.

---

### 16. **Line Detection** - Line Detection Filter
**What it does:** Detects lines in specific directions.

**Options:**
- Horizontal (H): Detects horizontal lines
- Vertical (V): Detects vertical lines
- Diagonal Left (DL): Detects 45° lines
- Diagonal Right (DR): Detects -45° lines

**When to use:** Detecting edges, boundaries, structural elements.

**Example:** Finding horizontal lines in a barcode, vertical lines in a fence.

---

### 17. **Sobel Filter** - Sobel Edge Detection
**What it does:** Detects edges by computing image gradients.

**Options:**
- Horizontal: Detects vertical edges (horizontal gradient)
- Vertical: Detects horizontal edges (vertical gradient)

**When to use:** General-purpose edge detection, object boundary detection.

**Example:** Outlining objects in an image.

---

### 18. **Roberts Filter** - Roberts Cross Edge Detection
**What it does:** Detects edges using 2×2 diagonal gradient operators.

**Characteristics:** Fast, simple, good for diagonal edges.

**When to use:** Quick edge detection, diagonal edge emphasis.

**Example:** Detecting edges in low-resolution images.

---

### 19. **Point Sharpening** - Laplacian Sharpening
**What it does:** Enhances edges and fine details by adding high-frequency components.

**How it works:** Adds the Laplacian (second derivative) back to the original image.

**When to use:** Making blurry images sharper, enhancing details.

**Example:** Sharpening a slightly out-of-focus photo.

---

### 20. **Line Sharpening** - Directional Sharpening
**What it does:** Enhances edges in specific directions.

**Options:** H (Horizontal), V (Vertical), DL (Diagonal Left), DR (Diagonal Right)

**When to use:** Emphasizing edges in a particular direction.

**Example:** Enhancing horizontal lines in a text document.

---

### 21. **Min Filter** - Minimum Filter
**What it does:** Replaces each pixel with the minimum value in its neighborhood.

**Parameters:** Window size (m × n)

**When to use:** Removing salt noise (bright spots), erosion-like effect.

**Example:** Removing white specks from a dark background.

---

### 22. **Max Filter** - Maximum Filter
**What it does:** Replaces each pixel with the maximum value in its neighborhood.

**Parameters:** Fixed 3×3 window

**When to use:** Removing pepper noise (dark spots), dilation-like effect.

**Example:** Removing black specks from a bright background.

---

### 23. **Median Filter** - Median Filter
**What it does:** Replaces each pixel with the median value in its neighborhood.

**Parameters:** Window size (m × n)

**When to use:** Removing salt-and-pepper noise while preserving edges.

**Example:** Cleaning up noisy images without blurring edges.

**Advantage:** Excellent for impulse noise, preserves edges better than mean filter.

---

### 24. **MidPoint Filter** - Midpoint Filter
**What it does:** Replaces each pixel with the average of the minimum and maximum values in its neighborhood.

**Formula:** `(min + max) / 2`

**Parameters:** Window size (m × n)

**When to use:** Reducing Gaussian and uniform noise.

**Example:** Smoothing images with moderate noise levels.

---

## Lab 7: Frequency Domain

### 25. **Fourier Transform** - Display Fourier Spectrum
**What it does:** Converts image from spatial domain to frequency domain and displays the magnitude spectrum.

**What you see:** Bright center (low frequencies), dimmer outer regions (high frequencies).

**When to use:** Analyzing frequency content, understanding image structure.

**Example:** Identifying periodic patterns, noise analysis.

---

### 26. **Inverse Fourier Transform** - Reconstruct from Frequency Domain
**What it does:** Converts frequency domain representation back to spatial domain.

**When to use:** After applying frequency domain filters.

**Example:** Reconstructing an image after frequency filtering.

---

### 27. **Ideal Low Pass** - Ideal Low-Pass Filter
**What it does:** Removes high frequencies (sharp edges, noise) while keeping low frequencies (smooth regions).

**Parameters:** Cutoff frequency D0

**Effect:** Smooths/blurs the image, removes fine details.

**When to use:** Noise reduction, smoothing.

**Example:** Removing high-frequency noise from an image.

**Note:** May cause ringing artifacts (Gibbs phenomenon).

---

### 28. **Ideal High Pass** - Ideal High-Pass Filter
**What it does:** Removes low frequencies (smooth regions) while keeping high frequencies (edges, details).

**Parameters:** Cutoff frequency D0

**Effect:** Enhances edges, removes background.

**When to use:** Edge detection, sharpening.

**Example:** Extracting edges from an image.

---

## Lab 8: Advanced Frequency Filters

### 29. **Butterworth Low Pass** - Butterworth Low-Pass Filter
**What it does:** Smooth low-pass filtering with gradual transition (no ringing).

**Parameters:** 
- D0: Cutoff frequency
- n: Filter order (higher = sharper transition)

**When to use:** Smoothing without ringing artifacts.

**Example:** Gentle noise reduction with smooth transitions.

**Advantage:** No ringing, smooth frequency response.

---

### 30. **Butterworth High Pass** - Butterworth High-Pass Filter
**What it does:** Smooth high-pass filtering with gradual transition.

**Parameters:**
- D0: Cutoff frequency
- n: Filter order

**When to use:** Edge enhancement without ringing.

**Example:** Sharpening with smooth frequency transitions.

---

### 31. **Gaussian Low Pass** - Gaussian Low-Pass Filter
**What it does:** Smooths image using Gaussian-shaped frequency response.

**Parameters:** D0 (standard deviation in frequency domain)

**When to use:** Optimal smoothing (no ringing, smooth transitions).

**Example:** High-quality noise reduction.

**Advantage:** Gaussian in frequency = Gaussian in spatial, no ringing.

---

### 32. **Gaussian High Pass** - Gaussian High-Pass Filter
**What it does:** Enhances edges using Gaussian-shaped frequency response.

**Parameters:** D0 (standard deviation)

**When to use:** Optimal edge enhancement.

**Example:** Sharpening with minimal artifacts.

---

## Lab 9: Noise Models

### 33. **Salt and Pepper** - Impulse Noise
**What it does:** Randomly sets pixels to black (pepper) or white (salt).

**Parameters:**
- ps: Salt density (white pixels)
- pp: Pepper density (black pixels)

**When to use:** Simulating sensor defects, testing noise filters.

**Example:** Simulating dead pixels on a camera sensor.

**Best removed by:** Median filter

---

### 34. **Uniform Noise** - Uniform Random Noise
**What it does:** Adds random noise uniformly distributed between [a, b].

**Parameters:**
- a: Minimum noise value
- b: Maximum noise value
- perc: Percentage of pixels affected

**When to use:** Simulating quantization noise, testing algorithms.

**Example:** Adding random brightness variations.

---

### 35. **Gaussian Noise** - Normal Distribution Noise
**What it does:** Adds noise following a Gaussian (normal) distribution.

**Parameters:**
- mean (m): Average noise value
- sigma (σ): Standard deviation (spread)
- perc: Percentage of pixels affected

**When to use:** Simulating sensor noise, thermal noise.

**Example:** Most common noise model in digital imaging.

**Characteristics:** Bell-shaped distribution, most values near mean.

---

### 36. **Rayleigh Noise** - Rayleigh Distribution Noise
**What it does:** Adds noise following Rayleigh distribution (skewed toward higher values).

**Parameters:**
- a: Location parameter
- b: Scale parameter

**When to use:** Modeling range imaging noise, radar systems.

**Example:** Simulating certain types of sensor noise.

---

### 37. **Exponential Noise** - Exponential Distribution Noise
**What it does:** Adds noise following exponential distribution.

**Parameters:**
- a: Rate parameter
- perc: Percentage of pixels affected

**When to use:** Modeling laser imaging noise, certain sensor types.

**Example:** Simulating time-between-events noise.

---

### 38. **Gamma Noise** - Gamma Distribution Noise
**What it does:** Adds noise following Gamma distribution (generalization of exponential).

**Parameters:**
- a: Rate parameter
- b: Shape parameter
- perc: Percentage of pixels affected

**When to use:** Modeling ultrasound imaging noise, laser imaging.

**Example:** Simulating multiplicative noise in medical imaging.

---

## Lab 10: Morphological Operations

### 39. **Erosion** - Morphological Erosion
**What it does:** Shrinks bright regions, removes small bright details.

**Structuring element:** 3×3 square

**When to use:** Removing noise, separating touching objects, thinning.

**Example:** Removing small white noise from a binary image.

**Effect:** Makes objects smaller, breaks thin connections.

---

### 40. **Dilation** - Morphological Dilation
**What it does:** Expands bright regions, fills small holes.

**Structuring element:** 3×3 square

**When to use:** Filling gaps, connecting nearby objects, growing regions.

**Example:** Connecting broken text characters.

**Effect:** Makes objects larger, fills small holes.

---

### 41. **Opening** - Morphological Opening
**What it does:** Erosion followed by dilation - removes small bright objects while preserving shape.

**Operation:** Opening = Erosion → Dilation

**When to use:** Removing small bright noise, smoothing object contours.

**Example:** Removing small white specks while keeping larger objects intact.

**Effect:** Smooths contours, breaks narrow isthmuses, eliminates small protrusions.

---

### 42. **Closing** - Morphological Closing
**What it does:** Dilation followed by erosion - fills small holes while preserving shape.

**Operation:** Closing = Dilation → Erosion

**When to use:** Filling small holes, connecting nearby objects.

**Example:** Filling small gaps in text characters.

**Effect:** Smooths contours, fuses narrow breaks, fills small holes.

---

### 43. **Boundary Extraction** - Extract Object Boundaries
**What it does:** Extracts the outline/perimeter of objects in a binary image.

**Formula:** Boundary = Original - Erosion(Original)

**When to use:** Finding object edges, contour detection.

**Example:** Extracting the outline of a shape for measurement.

---

### 44. **Region Filling** - Fill Enclosed Regions
**What it does:** Fills a region starting from a seed point until hitting boundaries.

**Parameters:**
- Seed Row: Starting point row
- Seed Column: Starting point column

**When to use:** Filling holes, flood fill operations.

**Example:** Filling the interior of a closed shape.

**How it works:** Iteratively dilates seed point within boundary complement.

---

## Bonus: Adaptive Filter

### 45. **Adaptive Filter** - Adaptive Median Filter
**What it does:** Adjusts filter window size based on local noise characteristics.

**Parameters:**
- Min Window Size: Starting window size
- Max Window Size: Maximum window size

**When to use:** Removing impulse noise while preserving fine details better than standard median filter.

**Example:** Cleaning heavily corrupted images while maintaining edge sharpness.

**Advantage:** Adapts to local image characteristics, better detail preservation.

**How it works:**
1. Starts with minimum window size
2. If median is not an impulse (between min and max), checks center pixel
3. If center pixel is impulse, replaces with median
4. Otherwise, increases window size and repeats
5. Stops when valid median found or max size reached

---

## 🎯 Quick Reference Guide

### **For Noise Reduction:**
- Gaussian noise → Gaussian filter, Mean filter
- Salt & Pepper → Median filter, Adaptive filter
- Uniform noise → Midpoint filter
- General smoothing → Gaussian Low Pass

### **For Edge Detection:**
- General edges → Sobel filter
- Diagonal edges → Roberts filter
- Specific directions → Line Detection
- Frequency domain → High-pass filters

### **For Sharpening:**
- Spatial domain → Point Sharpening, Line Sharpening
- Frequency domain → High-pass filters (Gaussian, Butterworth)

### **For Contrast Enhancement:**
- Automatic → Histogram Equalization
- Manual → Contrast Stretching
- Dark regions → LOG Transform
- Midtones → Gamma Correction

### **For Binary Image Processing:**
- Remove noise → Opening (bright noise), Closing (dark holes)
- Separate objects → Erosion
- Connect objects → Dilation
- Extract edges → Boundary Extraction
- Fill regions → Region Filling

---

## 📝 Notes

- All filters support both **RGB** and **Grayscale** images
- Filters automatically convert RGB to grayscale when needed
- No MATLAB toolbox functions used - all manual implementations
- Compatible with **MATLAB R2013a** and later

---

**Total Filters:** 45 (44 required + 1 bonus)
**Labs Covered:** 3, 4, 5, 6, 7, 8, 9, 10
**Implementation:** 100% Manual (No built-in image processing functions)
