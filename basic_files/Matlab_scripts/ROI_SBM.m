% List of open inputs
nrun = 1; % enter the number of runs here
jobfile = {'C:\Users\OUSHI\Desktop\neuroanatomical_bases_of_empathy\Matlab_scripts\ROI_SBM_job.m'};
jobs = repmat(jobfile, 1, nrun);
inputs = cell(0, nrun);
for crun = 1:nrun
end
spm('defaults', 'PET');
spm_jobman('run', jobs, inputs{:});
