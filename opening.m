I=imread('./images/circles.jpg');

if length(size(I))==3
    I=rgb2gray(I);
end

I2= ~im2bw(I);

se=strel('disk',10);

ero = imerode(I2,se);
dila=imdilate(ero,se);

dila = ~dila;


subplot(1,2,1);imshow(I);title("Original");hold on;
subplot(1,2,2);imshow(dila);title("After Opening");

