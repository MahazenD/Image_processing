I = imread('./images/jpn.jpeg');

if length(size(I)) == 3
    I = rgb2gray(I);
end


BW1 = edge(I,'prewitt');
BW2 = edge(I,'canny');
BW3 = edge(I,'sobel');
BW4 = edge(I,'roberts');

subplot(2,3,1);imshow(I);hold on;
subplot(2,3,2);imshow(BW1);hold on;
subplot(2,3,3);imshow(BW2);hold on;
subplot(2,3,4);imshow(BW3);hold on;
subplot(2,3,5);imshow(BW4);hold on;
        