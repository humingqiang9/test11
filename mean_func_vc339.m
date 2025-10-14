function avg = calculateMean(data)
    % This function calculates the mean of the input data
    avg = sum(data(:)) / numel(data);
end