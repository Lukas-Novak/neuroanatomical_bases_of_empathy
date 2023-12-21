%-----------------------------------------------------------------------
% Script for initial preprocessing (It is not using sample templa via
% DARTEL)
%-----------------------------------------------------------------------

%  It is necessary to use the following version of the CAT toolbox
%  (cat12_r2000.zip) - http://www.neuro.uni-jena.de/cat12/cat12_r2000.zip
%  newer version of this toolbox did not work; Error message was send to
%  the toolbox developer

% Setting environmental variables
directories.rdir = fileparts(pwd);  % root directory
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
folders = {'Anat'};           % folders for analysis    

% importing codes from which we want to process data from txt file
subs = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'))'; % this sign: '; is very important here

%% Segmentation, surface and thickness estimation
% Job saved on 01-Dec-2022 13:47:08 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
%  processing of surface ROIs all atlasse
for sub = subs                                                             % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.tools.cat.estwrite.data = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,folders{end}),'^ANAT-HiRes.*\.nii$')};
matlabbatch{1}.spm.tools.cat.estwrite.data_wmh = {''};
matlabbatch{1}.spm.tools.cat.estwrite.nproc = 5;
matlabbatch{1}.spm.tools.cat.estwrite.useprior = '';
matlabbatch{1}.spm.tools.cat.estwrite.opts.tpm = {'C:\Program Files\MATLAB\R2021a\spm12\tpm\TPM.nii'};
matlabbatch{1}.spm.tools.cat.estwrite.opts.affreg = 'mni';
matlabbatch{1}.spm.tools.cat.estwrite.opts.biasacc = 0.5;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.restypes.optimal = [1 0.3];
matlabbatch{1}.spm.tools.cat.estwrite.extopts.setCOM = 1;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.APP = 1070;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.affmod = 0;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.spm_kamap = 0;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.LASstr = 0.5;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.LASmyostr = 0;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.gcutstr = 2;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.WMHC = 2;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.registration.shooting.shootingtpm = {'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\templates_MNI152NLin2009cAsym\Template_0_GS.nii'};
matlabbatch{1}.spm.tools.cat.estwrite.extopts.registration.shooting.regstr = 0.5;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.vox = 1.5;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.bb = 12;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.SRP = 22;
matlabbatch{1}.spm.tools.cat.estwrite.extopts.ignoreErrors = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.BIDS.BIDSyes.BIDSfolder = '..\derivatives\CAT12.8.1_2000';
matlabbatch{1}.spm.tools.cat.estwrite.output.surface = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.surf_measures = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.neuromorphometrics = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.lpba40 = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.cobra = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.hammers = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.thalamus = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.suit = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.ibsr = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.ROImenu.atlases.ownatlas = {''};
matlabbatch{1}.spm.tools.cat.estwrite.output.GM.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.GM.mod = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.GM.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WM.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WM.mod = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.WM.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.CSF.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.CSF.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.CSF.mod = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.CSF.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.ct.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.ct.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.ct.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.pp.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.pp.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.pp.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WMH.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WMH.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WMH.mod = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.WMH.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.SL.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.SL.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.SL.mod = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.SL.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.TPMC.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.TPMC.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.TPMC.mod = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.TPMC.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.atlas.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.label.native = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.label.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.label.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.labelnative = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.bias.warped = 1;
matlabbatch{1}.spm.tools.cat.estwrite.output.las.native = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.las.warped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.las.dartel = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.jacobianwarped = 0;
matlabbatch{1}.spm.tools.cat.estwrite.output.warps = [1 0];
matlabbatch{1}.spm.tools.cat.estwrite.output.rmat = 0;
spm_jobman('run', matlabbatch);
    end
end

%% Extraction of Additional surface parameters (sulcus depth and gyrification)
%-----------------------------------------------------------------------
% Job saved on 01-Dec-2022 15:03:45 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
for sub = subs                                                             % subject loop
    directories.sdir = sub;                                 % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.surfextract.data_surf = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,"\derivatives\CAT12.8.1_2000\surf\"),'^lh.central.*\.gii$')};
% matlabbatch{1}.spm.tools.cat.stools.surfextract.data_surf = {'C:\Users\OUSHI\Desktop\asd_allocentric_memory_vmb\Data\MRI_data\s06\derivatives\CAT12.8.1_2000\surf\lh.central.sSubjectNo0006-1106-00001-000192.gii'};
matlabbatch{1}.spm.tools.cat.stools.surfextract.area = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.gmv = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.GI = 1;
matlabbatch{1}.spm.tools.cat.stools.surfextract.SD = 1;
matlabbatch{1}.spm.tools.cat.stools.surfextract.FD = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.tGI = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.lGI = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.GIL = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.surfaces.IS = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.surfaces.OS = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.norm = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.FS_HOME = '<UNDEFINED>';
matlabbatch{1}.spm.tools.cat.stools.surfextract.nproc = 3;
matlabbatch{1}.spm.tools.cat.stools.surfextract.lazy = 0;
spm_jobman('run', matlabbatch);
    end
end

%%  Resampling and smoothing of CORTICAL THICKNESS (12 mm filter used for smoothing)
%-----------------------------------------------------------------------
% Job saved on 04-Dec-2022 22:10:27 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
for sub = subs                                                             % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,"\derivatives\CAT12.8.1_2000\surf\"),'^lh.thickness.*')};
% matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {'C:\Users\OUSHI\Desktop\asd_allocentric_memory_vmb\Data\MRI_data\s04\derivatives\CAT12.8.1_2000\surf\lh.thickness.sSubjectNo0004-1106-00001-000192'};
matlabbatch{1}.spm.tools.cat.stools.surfresamp.merge_hemi = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.mesh32k = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.fwhm_surf = 12;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.lazy = 0;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.nproc = 3;
spm_jobman('run', matlabbatch);
    end
end
%%  Resampling and smoothing of GYRIFICATION (23 mm filter used for smoothing)
%-----------------------------------------------------------------------
% Job saved on 04-Dec-2022 22:16:23 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
for sub = subs                                                             % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,"\derivatives\CAT12.8.1_2000\surf\"),'^lh.gyrification.*')};
% matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {'C:\Users\OUSHI\Desktop\asd_allocentric_memory_vmb\Data\MRI_data\s04\derivatives\CAT12.8.1_2000\surf\lh.gyrification.sSubjectNo0004-1106-00001-000192'};
matlabbatch{1}.spm.tools.cat.stools.surfresamp.merge_hemi = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.mesh32k = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.fwhm_surf = 23;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.lazy = 0;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.nproc = 3;
spm_jobman('run', matlabbatch);
    end
end
%%  Resampling and smoothing of SULCUS DEPTH (12 mm filter used for smoothing)
%-----------------------------------------------------------------------
% Job saved on 04-Dec-2022 22:16:23 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------

% setting paths
file_path = fullfile(directories.rdir, '\Extracted_ROIs\');
cell_array_result = {file_path};

for sub = ["2901B"]                                                              % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,"\derivatives\CAT12.8.1_2000\surf\"),'^lh.depth.*')};
% matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = {'C:\Users\OUSHI\Desktop\asd_allocentric_memory_vmb\Data\MRI_data\s04\derivatives\CAT12.8.1_2000\surf\lh.depth.sSubjectNo0004-1106-00001-000192'};
matlabbatch{1}.spm.tools.cat.stools.surfresamp.merge_hemi = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.mesh32k = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.fwhm_surf = 12;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.lazy = 0;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.nproc = 3;
spm_jobman('run', matlabbatch);
    end
end