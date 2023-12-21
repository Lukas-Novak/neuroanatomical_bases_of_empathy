
clear all
close all

file = 'xlsx_with_ROI_atlases_merged_Schaefer2018_600Parcels.xlsx';

% 62 x 458
T = readtable(file,'VariableNamingRule','preserve');

y = T.TEQ;
plot(y);
xlabel('Subject');
ylabel('TEQ');
grid on

X = table2array(T(:,2:457));
[N,P] = size(X);
for p=1:P,
    m = mean(X(:,p));
    s(p) = std (X(:,p));
    X(:,p) = (X(:,p)-m)/s(p);
end
varnames = T.Properties.VariableNames;

% Remove columes with NaNs
ind = [];
for p=1:P,
    if sum(isnan(X(:,p)))>0
        ind = [ind,p];
    end
end
X(:,ind) = [];
varnames(ind)=[];

D.X = X;
D.y = y;
D.varnames = varnames;
D.T = T;

save destrieux_data D
