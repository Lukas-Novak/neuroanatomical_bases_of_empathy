
clear all
close all

load destrieux_data

[N,P] = size(D.X);
X = [D.X(:,1:60),ones(N,1)];

%-----------------------------------------------------------
% Select N-2 features with smallest pvalues
for p=1:P,
    [r,pp] = corrcoef(D.X(:,p),D.y);
    rabs(p) = abs(r(1,2));
    pval(p) = pp(1,2);
end

[tmp,ind] = sort(pval);
s1_ind = ind(1:N-2);
Xsel = [D.X(:,s1_ind),ones(N,1)];
s1_names = D.varnames(s1_ind);

%-----------------------------------------------------------
% Stepwise multiple regression
[b,se,pval,inmodel,stats] = stepwisefit(Xsel,D.y);

s2_ind = find(inmodel==1);
s2_names = s1_names(s2_ind);
Np = length(s2_ind);
disp('Selected features:');
for p=1:Np,
    disp(sprintf('%s',s2_names{p}));
end

%-----------------------------------------------------------
% Put those in multiple regression model
Xr = [Xsel(:,s2_ind),ones(N,1)];
[b,bint,r,rint,stats] = regress(D.y,Xr);
R2 = stats(1);
F = stats(2);
pval_full = stats(3);
yhat = Xr*b;

%-----------------------------------------------------------
% Plot fitted versus actual 
figure
plot(D.y,yhat','x');
xlabel('Actual');
ylabel('Fitted');
grid on
title(sprintf('R-squared = %1.2f',R2));