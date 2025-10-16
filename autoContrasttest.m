I=imread('./images/moon.png');

MF=autoContrast(I);

subplot(1,2,1);imshow(I);title("Original");hold on;
subplot(1,2,2);imshow(MF);title("Modify Auto Contrast");
