BG=imread('./images/BG.jpg');
FG=imread('./images/FG.jpg');

alpha1=alphaBlending(BG,FG,0.3);
alpha2=alphaBlending(BG,FG,0.7);

subplot(2,2,1);imshow(rgb2gray(BG));title("Background");hold on;
subplot(2,2,2);imshow(rgb2gray(FG));title("Foreground");hold on;
subplot(2,2,3);imshow(alpha1);title("α = 0.3 ");hold on;
subplot(2,2,4);imshow(alpha2);title("α = 0.7 ");hold on;
