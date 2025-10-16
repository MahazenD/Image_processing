I=imread('./images/bl.jpeg');

H=fspecial("gaussian",[5,5],1.5);
filImg=imfilter(I,H);

mask=I-filImg;

finalMask=mask*3;

finalImg=I+finalMask;

subplot(1,2,1);imshow(I);title("Original");hold on;
subplot(1,2,2);imshow(finalImg);title("Final");
