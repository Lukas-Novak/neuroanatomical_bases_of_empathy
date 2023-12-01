% List of open inputs
nrun = 1; % enter the number of runs here
jobfile = {'C:\Users\OUSHI\Desktop\asd_allocentric_memory_vmb\Matlab_scripts\transform_T_maps_job.m'};
jobs = repmat(jobfile, 1, nrun);
inputs = cell(0, nrun);
for crun = 1:nrun
end
spm('defaults', 'PET');
spm_jobman('run', jobs, inputs{:});