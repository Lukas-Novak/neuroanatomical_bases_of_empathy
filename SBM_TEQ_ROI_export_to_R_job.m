%-----------------------------------------------------------------------
% Job saved on 17-Nov-2021 10:46:38 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% import paths
wholecontent = fileread('paths_to_df_imgs\extract.ROI.to.R.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);

% path to save ROI
roi_path = {fullfile(pwd,'\ROI_for_R')};

matlabbatch{1}.spm.tools.cat.tools.calcroi.roi_xml = [img_paths];
matlabbatch{1}.spm.tools.cat.tools.calcroi.point = ',';
matlabbatch{1}.spm.tools.cat.tools.calcroi.outdir = [roi_path];
matlabbatch{1}.spm.tools.cat.tools.calcroi.calcroi_name = 'ROI';
