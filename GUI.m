function varargout = GUI(varargin)

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

function GUI_OpeningFcn(hObject, ~, handles, varargin)
handles.output = hObject;

filterFiles = { ...
    '--- BASIC CONVERSIONS ---', ...
    'Rgb2Gray', 'Gray2Binary', 'RGB2Binary', ...
    '--- POINT OPERATIONS ---', ...
    'Brightness', 'Negative', 'Contrast_Stretching', 'LOG_Transform', 'Gamma_Correction', 'Histogram_Equalization', ...
    'Histogram_Gray', 'Histogram_RGB', ...
    '--- SPATIAL FILTERS ---', ...
    'Correlation_Filter', 'Mean_Filter', 'Weight_Filter', 'Point_Sharpening', 'Line_Sharpening', ...
    '--- EDGE DETECTION ---', ...
    'Point_Detection', 'Line_Detection', 'Sobel_Filter', 'Roberts_Filter', ...
    '--- ORDER STATISTICS ---', ...
    'Min_Filter', 'Max_Filter', 'Median_Filter', 'MidPoint_Filter', ...
    '--- FREQUENCY DOMAIN ---', ...
    'Fourier_Transform', 'Inverse_Fourier_Transform', ...
    'Ideal_Low_Pass', 'Ideal_High_Pass', ...
    'Butterworth_Low_Pass', 'Butterworth_High_Pass', ...
    'Gaussian_Low_Pass', 'Gaussian_High_Pass', ...
    '--- NOISE MODELS ---', ...
    'Salt_and_Pepper', 'Uniform_Noise', 'Gaussian_Noise', 'Rayleigh_Noise', 'Exponential_Noise', 'Gamma_Noise', ...
    '--- MORPHOLOGICAL OPS ---', ...
    'Erosion', 'Dilation', 'Opening', 'Closing', 'Boundary_Extraction', 'Region_Filling', ...
    'Adaptive_Filter'};

set(handles.popupmenu1,'String',filterFiles);
guidata(hObject, handles);


function varargout = GUI_OutputFcn(hObject, eventdata, handles) 
varargout{1} = handles.output;

function pushbutton1_Callback(hObject, eventdata, handles)
[file,path] = uigetfile({'*.jpg;*.png;*.bmp','Images'});
if isequal(file,0)
    return;
end

handles.Image = imread(fullfile(path,file));  

axes(handles.axes1);   
imshow(handles.Image);

guidata(hObject, handles);  

function pushbutton3_Callback(hObject, eventdata, handles)
if ~isfield(handles,'Image')
    msgbox('Please load an image first.');
    return;
end

filters = get(handles.popupmenu1,'String'); 
val = get(handles.popupmenu1,'Value'); 
selectedFilter = filters{val};
img = handles.Image;

if strncmp(selectedFilter, '---', 3)
    return;
end

try
    switch selectedFilter
        case 'Rgb2Gray'
            Option = str2double(inputdlg('Enter Option (1-5):','RGBTOGRAY',1,{'1'}));
            output = RGBTOGRAY(img, Option);
        case 'Gray2Binary'
            output = Segmentation_Filter(img);
        case 'RGB2Binary'
            thres = str2double(inputdlg('Enter threshold (0-255):','Threshold',1,{'128'}));
            output = RGBToBin(img, thres, handles.axes2);
        case 'Brightness'
            brightness_offset = str2double(inputdlg('Enter brightness offset:','Brightness',1,{'50'}));
            output = adjust_brightness(img, brightness_offset);
        case 'Negative'
            output = Image_Transform(img, 'negative', 1);
        case 'Histogram_Gray'
            HistoGramGray(img, handles.axes2); return;
        case 'Histogram_RGB'
            HistoGramRGB(img, handles.axes2); return;
        case 'Contrast_Stretching'
            answer = inputdlg({'r_min','r_max','s_min','s_max'},'contrastStretch',1,{'0','255','0','255'});
            r_min = str2double(answer{1}); r_max = str2double(answer{2});
            s_min = str2double(answer{3}); s_max = str2double(answer{4});
            output = contrastStretch(img,r_min,r_max,s_min,s_max);
        case 'LOG_Transform'
            param = str2double(inputdlg('Enter parameter:','LOG',1,{'1'}));
            output = Image_Transform(img, 'log', param);
        case 'Gamma_Correction'
            gamma_val = str2double(inputdlg('Enter Gamma value:','Gamma',1,{'1.0'}));
            output = Gamma_Correction(img, gamma_val);
        case 'Histogram_Equalization'
            output = histogram_equalization(img);
        case 'Correlation_Filter'
            mask_str = inputdlg('Enter Mask:', 'Correlation', 1, {'[1 1 1; 1 1 1; 1 1 1]/9'});
            if ~isempty(mask_str)
                mask = str2num(mask_str{1}); 
                output = Correlation_Filter(img, mask);
            end
        case 'Mean_Filter'
            answer = inputdlg({'Height (m):', 'Width (n):'}, 'Mean Filter', 1, {'3', '3'});
            output = Mean_Filter(img, str2double(answer{1}), str2double(answer{2}));
        case 'Weight_Filter'
            output = Weight_Filter(img);
        case 'Point_Detection'
            output = Point_Detection(img);
        case 'Line_Detection'
            direction = str2double(inputdlg('Direction (1:H, 2:V, 3:DL, 4:DR):','Line Detection',1,{'1'}));
            output = Line_Detection(img, direction);
        case 'Sobel_Filter'
            direction = str2double(inputdlg('Direction (1:H, 2:V):','Sobel',1,{'1'}));
            output = Sobel_Filter(img, direction);
        case 'Roberts_Filter'
            output = Roberts_Filter(img);
        case 'Point_Sharpening'
            output = Point_Sharpening(img);
        case 'Line_Sharpening'
            ans = inputdlg('Direction (H, V, DL, DR):', 'Line Sharpening', 1, {'H'});
            output = Line_Sharpening(img, upper(ans{1}));
        case 'Min_Filter'
            answer = inputdlg({'Height (m):', 'Width (n):'}, 'Min Filter', 1, {'3', '3'});
            output = Min_Filter(img, str2double(answer{1}), str2double(answer{2}));
        case 'Max_Filter'
            output = max_filter(img);
        case 'Median_Filter'
            ans = inputdlg({'Height (m):', 'Width (n):'}, 'Median Filter', 1, {'3', '3'});
            output = Median_Filter(img, str2double(ans{1}), str2double(ans{2}));
        case 'MidPoint_Filter'
            answer = inputdlg({'Height (m):', 'Width (n):'}, 'MidPoint Filter', 1, {'3', '3'});
            output = MidPoint_Filter(img, str2double(answer{1}), str2double(answer{2}));
        case 'Fourier_Transform'
            output = Show_Fourier_Spectrum(img);
        case 'Inverse_Fourier_Transform'
            img_double = double(RGBTOGRAY(img, 1));
            F = fft2(img_double);
            output = uint8(real(ifft2(F)));
        case 'Ideal_Low_Pass'
            D0 = str2double(inputdlg('Cutoff Frequency (D0):','Ideal LP',1,{'50'}));
            output = ApplyFreqFilter(img, 'low', D0);
        case 'Ideal_High_Pass'
            D0 = str2double(inputdlg('Cutoff Frequency (D0):','Ideal HP',1,{'50'}));
            output = ApplyFreqFilter(img, 'high', D0);
        case 'Butterworth_Low_Pass'
            prompt = {'Cutoff (D0):', 'Order (n):'};
            answer = inputdlg(prompt, 'Butterworth LP', 1, {'30', '2'});
            output = Butterworth_Low_pass_filter(img, str2double(answer{1}), str2double(answer{2}));
        case 'Butterworth_High_Pass'
            prompt = {'Cutoff (D0):', 'Order (n):'};
            answer = inputdlg(prompt, 'Butterworth HP', 1, {'30', '2'});
            output = Butterworth_High_pass_filter(img, str2double(answer{1}), str2double(answer{2}));
        case 'Gaussian_Low_Pass'
            D0 = str2double(inputdlg('Cutoff (D0):','Gaussian LP',1,{'30'}));
            output = Gaussian_Low_pass_filter(img, D0);
        case 'Gaussian_High_Pass'
            D0 = str2double(inputdlg('Cutoff (D0):','Gaussian HP',1,{'30'}));
            output = Gaussian_High_pass_filter(img, D0);
        case 'Salt_and_Pepper'
            prompt = {'Salt Density:', 'Pepper Density:'};
            answer = inputdlg(prompt, 'Salt and Pepper', 1, {'0.02', '0.02'});
            output = SaltandPeppers(img, str2double(answer{1}), str2double(answer{2}));
        case 'Uniform_Noise'
            ans = inputdlg({'a:','b:','Percentage (0-100):'}, 'Uniform', 1, {'-50','50','5'});
            output = Uniform_Noise(img, str2double(ans{1}), str2double(ans{2}), str2double(ans{3}));
        case 'Gaussian_Noise'
            ans = inputdlg({'Mean:','Sigma:','Percentage (0-100):'}, 'Gaussian', 1, {'0','0.05','5'});
            output = Gaussian_Noise(img, str2double(ans{1}), str2double(ans{2}), str2double(ans{3}));
        case 'Rayleigh_Noise'
            ans = inputdlg({'a:','b:'}, 'Rayleigh', 1, {'9','5'});
            output = Rayleigh_Noise(img, str2double(ans{1}), str2double(ans{2}));
        case 'Exponential_Noise'
            ans = inputdlg({'a:','Percentage (0-100):'}, 'Exponential', 1, {'10','5'});
            output = Exponential_Noise(img, str2double(ans{1}), str2double(ans{2}));
        case 'Gamma_Noise'
            ans = inputdlg({'a:','b:','Percentage (0-100):'}, 'Gamma Noise', 1, {'10','2','5'});
            output = Gamma_Noise(img, str2double(ans{1}), str2double(ans{2}), str2double(ans{3}));
        case 'Erosion'
            output = Erosion_Filter(img);
        case 'Dilation'
            output = Dilation_Filter(img);
        case 'Opening'
            output = Opening_Filter(img);
        case 'Closing'
            output = Closing_Filter(img);
        case 'Boundary_Extraction'
            output = Boundary_Extraction(img);
        case 'Region_Filling'
            prompt = {'Seed Row:', 'Seed Column:'};
            ans = inputdlg(prompt, 'Region Filling', 1, {'100', '100'});
            output = Region_Filling(img, str2double(ans{1}), str2double(ans{2}));
        case 'Adaptive_Filter'
            prompt = {'Min Window Size:', 'Max Window Size:'};
            ans = inputdlg(prompt, 'Adaptive Filter', 1, {'3', '7'});
            if size(img, 3) == 3
                img_gray = RGBTOGRAY(img, 1);
            else
                img_gray = img;
            end
            output = Adaptive_filter(img_gray, str2double(ans{1}), str2double(ans{2}));
       
        otherwise
            output = img;
    end
    
    if exist('output', 'var') && ~isempty(output)
        axes(handles.axes2); imshow(output);
    end
catch ME
    msgbox(sprintf('Error in filter: %s\n%s', selectedFilter, ME.message));
end
guidata(hObject, handles);



% --- Executes on button press in pushbutton5.
function pushbutton5_Callback(hObject, eventdata, handles)
cla(handles.axes1, 'reset'); 
title(handles.axes1, ''); %

cla(handles.axes2, 'reset');
title(handles.axes2, ''); 

if isfield(handles, 'Image')
    handles = rmfield(handles, 'Image');
end
guidata(hObject, handles);

msgbox('Image Deleted Successfuly', 'Delete Image', 'help');

