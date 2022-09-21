% List of open inputs
nrun = 1; % enter the number of runs here
jobfile = {fullfile(pwd,'SBM_TEQ_resample_surfaces_gyrification_job.m')};
jobs = repmat(jobfile, 1, nrun);
inputs = cell(0, nrun);
for crun = 1:nrun
end
spm('defaults', 'FMRI');
spm_jobman('run', jobs, inputs{:});
