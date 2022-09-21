%-----------------------------------------------------------------------
% Job saved on 13-Nov-2021 21:23:54 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
% Extract additional surface parameters
%-------------------------------------------------x;----------------------
% Import of paths
% wholecontent = fileread('paths_to_df_imgs\reg.sbm.txt');
% img_paths = rmmissing(wholecontent);
% img_paths = strsplit(wholecontent, '\n')';

matlabbatch{1}.spm.tools.cat.stools.surfextract.data_surf = {
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2898B/Anat/surf/lh.central.ANAT-HiRes_2898B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2900B/Anat/surf/lh.central.ANAT-HiRes_2900B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2901B/Anat/surf/lh.central.ANAT-HiRes_2901B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2915B/Anat/surf/lh.central.ANAT-HiRes_2915B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2921B/Anat/surf/lh.central.ANAT-HiRes_2921B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2930B/Anat/surf/lh.central.ANAT-HiRes_2930B_11s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2931B/Anat/surf/lh.central.ANAT-HiRes_2931B_03s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2932B/Anat/surf/lh.central.ANAT-HiRes_2932B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2937B/Anat/surf/lh.central.ANAT-HiRes_2937B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2938B/Anat/surf/lh.central.ANAT-HiRes_2938B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2952B/Anat/surf/lh.central.ANAT-HiRes_2952B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2954B/Anat/surf/lh.central.ANAT-HiRes_2954B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2955B/Anat/surf/lh.central.ANAT-HiRes_2955B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2956B/Anat/surf/lh.central.ANAT-HiRes_2956B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2957B/Anat/surf/lh.central.ANAT-HiRes_2957B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2958B/Anat/surf/lh.central.ANAT-HiRes_2958B_11s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2959B/Anat/surf/lh.central.ANAT-HiRes_2959B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2965A/Anat/surf/lh.central.ANAT-HiRes_2965A_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part1small/2966B/Anat/surf/lh.central.ANAT-HiRes_2966B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2967B/Anat/surf/lh.central.ANAT-HiRes_2967B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2968B/Anat/surf/lh.central.ANAT-HiRes_2968B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2969B/Anat/surf/lh.central.ANAT-HiRes_2969B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2975B/Anat/surf/lh.central.ANAT-HiRes_2975B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2983B/Anat/surf/lh.central.ANAT-HiRes_2983B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2984B/Anat/surf/lh.central.ANAT-HiRes_2984B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2985B/Anat/surf/lh.central.ANAT-HiRes_2985B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2986B/Anat/surf/lh.central.ANAT-HiRes_2986B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2987B/Anat/surf/lh.central.ANAT-HiRes_2987B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/2990B/Anat/surf/lh.central.ANAT-HiRes_2990B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3098B/Anat/surf/lh.central.ANAT-HiRes3098B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3099B/Anat/surf/lh.central.ANAT-HiRes3099B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3100B/Anat/surf/lh.central.ANAT-HiRes3100B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3101B/Anat/surf/lh.central.ANAT-HiRes3101B_11s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3102B/Anat/surf/lh.central.ANAT-HiRes3102B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3103B/Anat/surf/lh.central.ANAT-HiRes3103B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part2small/3162B/Anat/surf/lh.central.ANAT-HiRes3162B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3175B/Anat/surf/lh.central.ANAT-HiRes3175B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3180B/Anat/surf/lh.central.ANAT-HiRes3180B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3181B/Anat/surf/lh.central.ANAT-HiRes3181B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3202B/Anat/surf/lh.central.ANAT-HiRes3202B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3203B/Anat/surf/lh.central.ANAT-HiRes3203B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3204B/Anat/surf/lh.central.ANAT-HiRes3204B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3251B/Anat/surf/lh.central.ANAT-HiRes3251B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3252B/Anat/surf/lh.central.ANAT-HiRes3252B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3254B/Anat/surf/lh.central.ANAT-HiRes3254B_03s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3266B/Anat/surf/lh.central.ANAT-HiRes3266B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3268B/Anat/surf/lh.central.ANAT-HiRes3268B_02s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part3small/3271B/Anat/surf/lh.central.ANAT-HiRes3271B_03s_t1_mprage_sag_p2_1iso_.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part4small/3479B/Anat/surf/lh.central.ANAT-HiRes_3479B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part4small/3623B/Anat/surf/lh.central.ANAT-HiRes_3623B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part4small/3760B/Anat/surf/lh.central.ANAT-HiRes_3760B_02s_t1_mprage_sag_p2_1iso.gii'
'E:/CITECH fMRI MRI data 2020/STATE_part4small/3856B/Anat/surf/lh.central.ANAT-HiRes_3856B_02s_t1_mprage_sag_p2_1iso.gii'
                                                             };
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
matlabbatch{1}.spm.tools.cat.stools.surfextract.nproc = 0;
matlabbatch{1}.spm.tools.cat.stools.surfextract.lazy = 0;
