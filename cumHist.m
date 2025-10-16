function H=cumHist(h)

K=length(h);
H=zeros(1,K);

H(1)=h(1);

for x=2:K
    H(x)=H(x-1)+h(x);
end