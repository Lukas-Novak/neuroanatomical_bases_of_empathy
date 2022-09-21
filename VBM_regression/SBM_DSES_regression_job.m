%-----------------------------------------------------------------------
% Job saved on 12-Nov-2021 23:04:59 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% Import of the TEQ scores
wholecontent = fileread('teq.scores.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
teq.score = str2double(linestokeep);
teq.score = rmmissing(teq.score);

% Import of age 
wholecontent = fileread('ages.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
age = str2double(linestokeep);
age = rmmissing(age);

matlabbatch{1}.spm.stats.factorial_design.dir = {'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\regression_dir'};
matlabbatch{1}.spm.stats.factorial_design.des.mreg.scans = {
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2898B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2900B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2901B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2915B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2921B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2930B_11s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2931B_03s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2932B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2937B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2938B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2952B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2954B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2955B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2956B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2957B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2958B_11s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2959B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2965A_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2966B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2967B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2968B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2969B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2975B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2983B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2984B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2985B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2986B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2987B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_2990B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_3479B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_3623B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_3760B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes_3856B_02s_t1_mprage_sag_p2_1iso_affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3098B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3099B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3100B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3101B_11s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3102B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3103B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3162B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3175B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3180B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3181B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3202B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3203B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3204B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3251B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3252B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3254B_03s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3266B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3268B_02s_t1_mprage_sag_p2_1iso__affine.nii,1'
'C:\Users\OUSHI\Desktop\neural_networks_of_empathy\data_MRI_for_analysis\smwrp1ANAT-HiRes3271B_03s_t1_mprage_sag_p2_1iso__affine.nii,1'
};
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.c = [teq.score];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.cname = 'TEQ';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.iCC = 1;
matlabbatch{1}.spm.stats.factorial_design.des.mreg.incint = 1;
matlabbatch{1}.spm.stats.factorial_design.cov.c = [Age];
matlabbatch{1}.spm.stats.factorial_design.cov.cname = 'age';
matlabbatch{1}.spm.stats.factorial_design.cov.iCFI = 1;
matlabbatch{1}.spm.stats.factorial_design.cov.iCC = 1;
matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
