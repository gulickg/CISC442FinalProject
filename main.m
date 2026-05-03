clear; clc; close all;

templateFolder = "templates";
videoPath = fullfile("videos", "test_video.mp4");

letters = ["A","B","C","L","O","V","Y"];

% Load template features
templateFeatures = [];

for i = 1:length(letters)
    img = imread(fullfile(templateFolder, letters(i) + ".jpg"));
    mask = preprocess_hand(img);
    feats = extract_features(mask);
    templateFeatures = [templateFeatures; feats];
end

% Read video
v = VideoReader(videoPath);
predictions = strings(0);

frameStep = 10;
frameCount = 0;

while hasFrame(v)
    frame = readFrame(v);
    frameCount = frameCount + 1;

    if mod(frameCount, frameStep) ~= 0
        continue;
    end

    mask = preprocess_hand(frame);
    feats = extract_features(mask);

    predictedLetter = predict_letter(feats, templateFeatures, letters);
    predictions(end+1) = predictedLetter;

    imshow(frame);
    title("Predicted Letter: " + predictedLetter);
    drawnow;
end

finalWord = clean_predictions(predictions);

disp("Raw predictions:");
disp(predictions);

disp("Final translated word:");
disp(finalWord);