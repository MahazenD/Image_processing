I=imread('./images/baboon.png');
I=rgb2gray(I);

J=imnoise(I,'salt & pepper');

fun2 = @(x) min(x(:));
A = nlfilter(J,[3 3],fun2);

fun1 = @(x) median(x(:));
B = nlfilter(J,[3 3],fun1);

fun3 = @(x) max(x(:));
C = nlfilter(J,[3 3],fun3);

subplot(2,2,1);imshow(J);title("Original");hold on;
subplot(2,2,2);imshow(A);title("Minimum");hold on;
subplot(2,2,3);imshow(B);title("Median");hold on;
subplot(2,2,4);imshow(C);title("Maximum");