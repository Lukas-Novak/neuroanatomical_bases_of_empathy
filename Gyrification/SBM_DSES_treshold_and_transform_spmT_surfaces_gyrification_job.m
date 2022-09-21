%-----------------------------------------------------------------------
% Job saved on 14-Nov-2021 14:11:56 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
% Threshold and transform spmT surfaces
%-----------------------------------------------------------------------

%  We converted spmT-maps to correlation in order to incease
%  interpretability of results. However, if conversion is not desired it is possible to define the 
%  extent treshdold as a p-value. In this case, expected number of vertex
%  per cluster was choosen (see cat12 manual, p. 35)
%-----------------------------------------------------------------------
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.data_T2x = {fullfile(pwd,'\regression_gyrification_dir\spmT_0001.gii')};
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.sel = 3;
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.threshdesc.fwe.thresh05 = 0.05;
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.inssverse = 1;
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.cluster.fwe2.thresh05 = 0.05;
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.cluster.fwe2.noniso = 1;
