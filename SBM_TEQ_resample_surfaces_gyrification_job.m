%-----------------------------------------------------------------------
% Job saved on 18-Nov-2021 22:08:57 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% Import of paths
wholecontent = fileread('paths_to_df_imgs\resample.gyr.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);

matlabbatch{1}.spm.tools.cat.stools.surfresamp.data_surf = [img_paths];
matlabbatch{1}.spm.tools.cat.stools.surfresamp.merge_hemi = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.mesh32k = 1;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.fwhm_surf = 20;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.lazy = 0;
matlabbatch{1}.spm.tools.cat.stools.surfresamp.nproc = 0;
