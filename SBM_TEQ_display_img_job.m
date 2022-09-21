%-----------------------------------------------------------------------
% Job saved on 12-Nov-2021 14:03:02 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
%matlabbatch{1}.spm.util.disp.data = {fullfile(pwd, '\data_MRI_for_analysis\smwrp1ANAT-HiRes3098B_02s_t1_mprage_sag_p2_1iso__affine.nii')};
%matlabbatch{1}.spm.util.disp.data = {corr};
corr = fileread('reg.img.txt');
matlabbatch{1}.spm.util.disp.data = {corr};