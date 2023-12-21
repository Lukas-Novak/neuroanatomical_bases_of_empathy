
clear all
close all

load destrieux_data

[N,P] = size(D.X);

ncomp = 1;
[xL,yL,xS,yS,beta,pctvar] = plsregress(D.X,D.y,ncomp);

figure
plot(xL);
ylabel('Loading');
xlabel('Regressor');
grid on

figure
plot(beta(2:end));
ylabel('beta');
xlabel('Regressor');
grid on

%-----------------------------------------------------------
% Plot fitted versus actual 
X = [ones(N,1),D.X];
yhat = X*beta;

figure
plot(D.y,yhat','x');
xlabel('Actual');
ylabel('Fitted');
grid on
title(sprintf('R-squared = %1.2f',pctvar(2)));
unexp_vary = std(D.y-yhat)^2;
vary = std(D.y)^2;
r2 = 1 - unexp_vary/vary

%-----------------------------------------------------------
% Plot fitted versus actual 
for p=1:P,
    disp(sprintf('%d %s',p,D.varnames{p}));
end