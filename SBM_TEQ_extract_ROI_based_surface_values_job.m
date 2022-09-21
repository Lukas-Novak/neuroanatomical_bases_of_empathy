%-----------------------------------------------------------------------
% Job saved on 16-Nov-2021 22:30:03 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
% if there is a need to find file in computer then following commad might
% be used; however there is need to edit this to work adequatelly 
% [dir('C:\Program Files\**\*lh.Schaefer2018_600Parcels_17Networks_order.annot')]
%-----------------------------------------------------------------------

% Import of paths
wholecontent = fileread('paths_to_df_imgs\ext.ROI.fr.surf.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);

matlabbatch{1}.spm.tools.cat.stools.surf2roi.cdata = {[img_paths]}';
matlabbatch{1}.spm.tools.cat.stools.surf2roi.rdata = {                                                     
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_100Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_200Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_400Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_600Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_DK40.freesurfer.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_HCP_MMP1.freesurfer.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_a2009s.freesurfer.annot'};
