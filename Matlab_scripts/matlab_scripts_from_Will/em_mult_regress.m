
clear all
close all

load destrieux_data

[N,P] = size(D.X);

% As is, this script is biased as feature selection 
% should use different data than final model 
% i.e. cross-val needed

%-----------------------------------------------------------
% Select features with small pvalues
for p=1:P,
    [r,pp] = corrcoef(D.X(:,p),D.y);
    rabs(p) = abs(r(1,2));
    pval(p) = pp(1,2);
end

pval_thresh=0.01;
ind = find(pval<pval_thresh);
Np = length(ind);
Xsel = [D.X(:,ind),ones(N,1)];
disp('Selected features:');
for p=1:Np,
    disp(sprintf('%s',D.varnames{ind(p)}));
end

%-----------------------------------------------------------
% Put those in multiple regression model
[b,bint,r,rint,stats] = regress(D.y,Xsel);
R2 = stats(1);
F = stats(2);
pval_full = stats(3);
yhat = Xsel*b;

%-----------------------------------------------------------
% Plot fitted versus actual 
figure
plot(D.y,yhat','x');
xlabel('Actual');
ylabel('Fitted');
grid on
title(sprintf('R-squared = %1.2f',R2));