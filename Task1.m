clc; clear; close all;

% Get the folder containing the images
inputFolder = 'test1_images';

% Folder to saved the process images
outputFolder = 'output_images';

% Create 'output_images' folder if it doesn't exist
if ~exist(outputFolder, 'dir') 
    mkdir(outputFolder);
end

% Get all files inside the inputFolder
files = dir(fullfile(inputFolder, '*.*'));

% Luminance weights for RGB-to-grayscale conversion
a = 0.2989;
b = 0.5870;
c = 0.1140;

% Iterate to all images
for k = 1:length(files)
    
    if files(k).isdir
        continue
    end
    
    % Build full file path and load each images 
    filename = fullfile(inputFolder, files(k).name);
    img = imread(filename);

    % Skip non-RGB images
    if size(img,3) ~= 3
        continue
    end

    [rows, cols, ~] = size(img);

    % Find the midpoint to divide image into quadrants
    midRow = floor(rows/2);
    midCol = floor(cols/2);

    % Iterate every pixel of each image loaded
    for i = 1:rows
        for j = 1:cols

            % Quadrant conditions (Cartesian orientation)
            % Q1: top-right
            % Q3: bottom-left
            if (i <= midRow && j > midCol) || (i > midRow && j <= midCol)

                % Extract individual RGB channel values
                R = img(i,j,1);
                G = img(i,j,2);
                B = img(i,j,3);
    
                % Compute weighted grayscale value and cast back to uint8
                gray_value = uint8(a*double(R) + b*double(G) + c*double(B));

                % Set all three channels to the grayscale value (produces gray pixel)
                img(i,j,1) = gray_value;
                img(i,j,2) = gray_value;
                img(i,j,3) = gray_value;

            end
        end
    end

    % Display result
    figure;
    imshow(img);
    title(['Processed Image: ', files(k).name], ...
        "FontName","Arial","FontSize",16,"FontWeight","bold");

    % Saving all images
    outputFile = fullfile(outputFolder, ...
        ['processed_', files(k).name]);
    imwrite(img, outputFile);

    % pixel info: (X, Y) [R G B]
    impixelinfo;
end