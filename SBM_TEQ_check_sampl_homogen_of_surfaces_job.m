%-----------------------------------------------------------------------
% Job saved on 14-Nov-2021 11:45:13 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% Import of paths
wholecontent = fileread('paths_to_df_imgs\qual.check.of.res.and.smo.img.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);
% [img_paths]
%-----------------------------------------------------------------------

matlabbatch{1}.spm.tools.cat.stools.check_mesh_cov.data_surf = {
                                                                [img_paths]
                                                                }';
matlabbatch{1}.spm.tools.cat.stools.check_mesh_cov.data_xml = {''};
matlabbatch{1}.spm.tools.cat.stools.check_mesh_cov.c = cell(1, 0);
