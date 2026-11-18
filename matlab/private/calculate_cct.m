function cct = calculate_cct(spd, cmf)
    % Calculate CCT using McCamy's cubic approximation
    % Inputs: spd.val, cmf.x, cmf.y, cmf.z (sampled at identical wavelengths)

    X = sum(spd.val .* cmf.x);
    Y = sum(spd.val .* cmf.y);
    Z = sum(spd.val .* cmf.z);

    sum_XYZ = X + Y + Z;
    x = X ./ sum_XYZ;
    y = Y ./ sum_XYZ;

    % McCamy's formula
    n = (x - 0.3320) ./ (0.1858 - y);
    cct = 449 .* (n.^3) + 3525 .* (n.^2) + 6823.3 .* n + 5520.33;
end