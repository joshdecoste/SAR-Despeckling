function enl = ENL(img)
img = double(img);

img_mean = mean(img(:));

img_std = std(img(:));

enl = (img_mean / img_std)^2;
end