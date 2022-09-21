% List of open inputs7
%-----------------------------------------------------------------------
% RRIOR RUNNING THIS SCRIP, THERE IS NEED IN SPM GUI TO GO TO RESULTS →
% SELECT MAT FILE → CREATE CONTRAST AND DISPLAY RESULTS! AFTER THAT THE spmT_0001.gii
% FILE IS CREATED AND THIS SCRIPT CAN BE RUNN 
%-----------------------------------------------------------------------
nrun = 1; % enter the number of runs here
jobfile = {fullfile(pwd,'SBM_TEQ_treshold_and_transform_spmT_surfaces_job.m')};
jobs = repmat(jobfile, 1, nrun);
inputs = cell(0, nrun);
for crun = 1:nrun
end
spm('defaults', 'FMRI');
spm_jobman('run', jobs, inputs{:});
