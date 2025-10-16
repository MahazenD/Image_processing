function I = autoContrast(I)

if length(size(I))==3
    I=rgb2gray(I);
end

[row,col]=size(I);

k=256;
alow = min(min(I));
ahigh = max(max(I));
amin = 0;
amax = k-1;

for i=1:row
    for j=1:col
        a=I(i,j);
        a=amin+(a-alow)*((amax-amin)/(ahigh-alow));
        I(i,j)=a;
    end
end