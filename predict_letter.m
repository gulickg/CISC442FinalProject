function predictedLetter = predict_letter(feats, templateFeatures, letters)

    % Euclidean distance to each template
    distances = vecnorm(templateFeatures - feats, 2, 2);

    [~, idx] = min(distances);

    predictedLetter = letters(idx);
end