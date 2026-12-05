function ssi = SSI(img_initial,img_final)

img_initial = double(img_initial);
img_final = double(img_final);

img_initial_mean = mean(img_initial(:));
img_final_mean = mean(img_final(:));

img_initial_std = std(img_initial(:));
img_final_std = std(img_final(:));

ssi = (img_final_std/img_final_mean) / (img_initial_std/img_initial_mean);

end