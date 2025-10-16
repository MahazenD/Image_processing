function I=alphaBlending(IBG,IFG,alpha)

if length(size(IBG))==3
    IBG=rgb2gray(IBG);
end
if length(size(IFG))==3
    IFG=rgb2gray(IFG);
end

I=IBG;

[row,col]=size(I);

for i=1:row
    for j=1:col
        I(i,j)=alpha*IBG(i,j)+(1-alpha)*IFG(i,j);
    end
end



