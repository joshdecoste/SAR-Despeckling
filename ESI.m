
% Edge Saving Index (ESI)
function esi = ESI(img_initial, img_final)

img_initial = double(img_initial);
img_final = double(img_final);

% Calculate horizontal and vertical differences
H_initial = img_initial(1:end-1, :) - img_initial(2:end, :);
V_initial = img_initial(:, 1:end-1) - img_initial(:, 2:end);

H_final = img_final(1:end-1, :) - img_final(2:end, :);
V_final = img_final(:, 1:end-1) - img_final(:, 2:end);

% Remove the edge case
H_initial = H_initial(:,1:end-1);
V_initial = V_initial(1:end-1,:);

H_final = H_final(:,1:end-1);
V_final = V_final(1:end-1,:);

% Calculate gradients
Grad_initial = sqrt(H_initial.^2 + V_initial.^2);
Grad_final = sqrt(H_final.^2 + V_final.^2);

% Calculate ESI
esi = sum(Grad_final(:)) / sum(Grad_initial(:));

end
