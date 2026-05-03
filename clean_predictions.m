%process images to go to extract features
function finalWord = clean_predictions(predictions)

    if isempty(predictions)
        finalWord = "";
        return;
    end

    cleaned = strings(0);
    previous = "";

    for i = 1:length(predictions)
        current = predictions(i);

        if current ~= previous
            cleaned(end+1) = current;
            previous = current;
        end
    end

    finalWord = join(cleaned, "");
end