%-----------------------------------------------------------------------
% Job saved on 13-Nov-2021 17:53:54 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% just a trial to get automatic load of the data
%----------------------------------------------------------------------
%  Resample and Smooth Surface Data
%-----------------------------------------------------------------------
% Import of paths
wholecontent = fileread('paths_to_df_imgs\resamle.surf.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);

matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = [img_paths];
matlabbatch{1}.spm.tools.cat.stools.surfresamp.merge_hemi = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.mesh32k = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.fwhm_surf = 15;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.lazy = 0;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.nproc = 0;
