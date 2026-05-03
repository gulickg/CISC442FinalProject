%grace
function mask = preprocess_hand(img)

    % Resize for consistency
    img = imresize(img, [300 300]);

    % Convert to HSV
    hsvImg = rgb2hsv(img);

    H = hsvImg(:,:,1);
    S = hsvImg(:,:,2);
    V = hsvImg(:,:,3);

    % Basic skin-color threshold
    mask = (H > 0.01 & H < 0.12) & ...
           (S > 0.15 & S < 0.75) & ...
           (V > 0.25);

    % Clean mask
    mask = imfill(mask, "holes");
    mask = bwareaopen(mask, 500);
    mask = imclose(mask, strel("disk", 8));

    % Keep largest object
    cc = bwconncomp(mask);

    if cc.NumObjects > 0
        numPixels = cellfun(@numel, cc.PixelIdxList);
        [~, idx] = max(numPixels);

        cleanMask = false(size(mask));
        cleanMask(cc.PixelIdxList{idx}) = true;
        mask = cleanMask;
    end
end