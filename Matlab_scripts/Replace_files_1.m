%% Processing pipeline (major steps): 
% ...........................................................................................................................
% 1. There is need to rename relevant folders (so all relevant DICOM files can be converted to NIFTI)
%   1.1 There is need to delete "structural" files form some directories so relevant directories can be renamed to "structural"
% 2. Renaming 'FATNAVS_origin' and '015FATNAVS_2022' directories to "structural"
% 3. Conversion of DICOM to NIFTI format
% 4. Replacing origin files in each subject folder for origins download in a large separate folder (015FATNAVS_originfiles) - these are 100% correct
% 5. Replacing transformatino matrix in NIFTI file in each subject for transformation matrix which is stored in origin file
% ...........................................................................................................................
%% Setting up path to SPM and project directory
%  Working directory should be placed in the "Matlab_scripts" directory

clear

if (exist("asd_allocentric_memory_vmb\Matlab_scripts") < 1);
    disp("There is need to set a path to correct directory. Looking for appropriate file according to which path will be set...");
    path_to_script = dir(fullfile('C:\Users','**','conversion.m'));
    addpath = path_to_script.folder;
    disp (["Setting path to the following directory:", path_to_script.folder]);
else
end
    if exist("asd_allocentric_memory_vmb\Matlab_scripts") > 1
        disp ("Path is already set to the asd_allocentric_memory_vmb\Matlab_scripts")
end

% if (exist('X:\My Documents\spm12') > 1)
%     addpath 'X:\My Documents\spm12'
%     disp("Setting path to: X:\My Documents\spm12");
% else
%     disp("X:\My Documents\spm12 does not exist! ");
% end

% Directories and folders

directories.rdir = fileparts(pwd);  % root directory
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
                                                                 % TR in seconds
folders = {'structural'}; % {'BOLD'; 'fieldmaps';'structural'};   %{'015FATNAVS_2022'};    %   {'FATNAVS_origin'};    %                      % folders for analysis   {'BOLD'; 'fieldmaps'; 'Structural'};       
%% Setting name of files to rename
% ...................................................................
% This is currently turned off as Torben did not write what to do with
% probmematic folders if Torben will confrirm that they cen be treated in the same way as the normal files
%  then these nubmers: 58 and 76 have to be added into the sequence of
%  numbers to the following section: Converting files from DICOM to NIFTI
% ..................................................................

% directories_with_wrong_name_numers = [58 76]; % subjects who have structural data in directory with wrong name 

%  in subject s76, files has to be deleted manually but renaming can be done automatically: 
% if exist(fullfile(directories.rdir,directories.wdir,"s76","FATNAVS_origin"))
% rmdir(fullfile(directories.rdir,directories.wdir,"s76","FATNAVS_origin"), "s");
% end

%%  Removal of strucural files  - this was just for code testing purpouses and can be deleted
%  there is need to remove "structural" files in order to replace them with
%  directory
%  for i = directories_with_wrong_name_numers
%      director_to_correct = sprintf('s%02d',i);
%...............................................................................................................
%   just to create folder which can be consequently delted
%       mkdir(fullfile(directories.rdir,directories.wdir,director_to_correct,"FATNAVS_origin"))
%  just to create text filew which will be consequently deleted     
%  filename = sprintf('structural.txt', "df")
%  fid = fopen(fullfile(fullfile(directories.rdir,directories.wdir,director_to_correct), filename), 'w');
%  fclose(fid)
%...............................................................................................................

%     structural_file_to_remove = dir(fullfile(directories.rdir,directories.wdir,director_to_correct, 'structural*'));
%     structural_file_to_remove = structural_file_to_remove.name;
%     delete(fullfile(directories.rdir,directories.wdir,director_to_correct,structural_file_to_remove));
%      disp("Following structural file removed:");
%      disp(director_to_correct)
%      
%      name_of_wrong_directories = {'FATNAVS_origin'; '015FATNAVS_2022'};
%      NewSubFolder = "structural";
% end
    
%% Renaming 'FATNAVS_origin' and '015FATNAVS_2022' directories to "structural"  
% ...................................................................
% This is currently turned off as Torben did not write what to do with
% probmematic folders if Torben will confrirm that they cen be treated in the same way as the normal files
%  then these nubmers: 58 and 76 have to be added into the sequence of
%  numbers to the following section: Converting files from DICOM to NIFTI
% ..................................................................
%       name_of_wrong_directories = {'FATNAVS_origin'; '015FATNAVS_2022'};
%      NewSubFolder = "structural";
% % identifying directories to rename 
% for i = directories_with_wrong_name_numers
%     director_to_correct = sprintf('s%02d',i);
% 
%      for wrong_dires = name_of_wrong_directories
%          for odrder_of_wrong_dires = 1:numel(wrong_dires)
%           if exist(fullfile(directories.rdir,directories.wdir,director_to_correct,wrong_dires{odrder_of_wrong_dires})) > 1
%               diary myDiaryFile.txt
%           disp(fullfile(directories.rdir,directories.wdir,director_to_correct,wrong_dires{odrder_of_wrong_dires}));
%           diary off
%              end 
%          end
%      end 
% end
% 
% % writing text file containing names of directories to rename
% fid = fopen('myDiaryFile.txt','r');
% txt = fread(fid,'*char')';
% paths_to_rename = rmmissing(splitlines(txt));
% fclose('all'); 
% %  removal of myDiaryFile - it is not needed anymore
%  if (exist(fullfile(pwd,'myDiaryFile.txt')))
%   delete("myDiaryFile.txt");
%  end
% 
% % Renamming directories
%     for dir_to_rename  = paths_to_rename
%         for length = 1:numel(paths_to_rename)
%         movefile([dir_to_rename{length}], fullfile(fileparts(dir_to_rename{length}),"structural"));
%         disp(["The following directories were successfully renamed:", dir_to_rename{length}])
%         end
%     end
%% Converting files from DICOM to NIFTI

 subs =  [3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 52 53 55 56 57 59 60 61 63 64 65 66 67 68 69 70 71 73 74 75 77 78]; 
 % subjects: 1,2,21,50,51,58,72,76 were removed as there was no structural data here
 % there is no subject 54,62 - thus not included in the sequence above
 % if Thorben will confirm, than 58 and 76 should be added into the sequence above   
%  ......................................
%  ......................................
 % were extracted from folders which were not initially named "structural"
  miss.mri.dat = [1 2 21 50 51 72 54 62]; % preparation for writing csv files with these codes
  csvwrite(fullfile(pwd,'\missing.mri.codes.csv'), miss.mri.dat)
    
%% convert all raw files to nifti format
 for sub = subs                                                             % subject loop
     directories.sdir = sprintf('s%02d',sub);                                % subject specific directory
    for fol = 1:numel(folders)
        clear matlabbatch
        imgs = spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,folders{fol}),'\.dcm$');
        imgs = mat2cell(imgs,ones(size(imgs,1),1),size(imgs,2));
        matlabbatch{1}.spm.util.dicom.data = imgs;
        matlabbatch{1}.spm.util.dicom.root = 'flat';
        matlabbatch{1}.spm.util.dicom.outdir = {fullfile(directories.rdir,directories.wdir,directories.sdir,folders{fol})};
        matlabbatch{1}.spm.util.dicom.convopts.format = 'nii';
        matlabbatch{1}.spm.util.dicom.convopts.icedims = 0;
        spm_jobman('run', matlabbatch);
        disp(["Conversion from DICOM to NIFTI successfull in subject:" sub]);
    end
 end
% lav en kopi af disse billeder og prÃ¸v med spm_check_registration for at
% verificere resultatet
% end
%% Replacing origins files %%
%  Path of files
origin_path = 'Data\015FATNAVS_originfiles';
inputFullFileName = fullfile(directories.rdir, origin_path);
names_of_origion_files = rmmissing(ls(inputFullFileName));
origin_files_removed_prefix = erase(string(names_of_origion_files),"2022Origin_s00");
origin_files_removed_suffic = erase(string(origin_files_removed_prefix),".nii");
sub_id_sting=strcat('s',origin_files_removed_suffic);
    
srcDirectory = inputFullFileName; % path to correct files

files = string(names_of_origion_files); % correct files

% loop across subjects
for fileIdx = 1:size(files,1)
    srcPath = fullfile(srcDirectory,files);
    destPath = fullfile(directories.rdir,directories.wdir,sub_id_sting,folders);
    copyfile(srcPath{fileIdx}, destPath{fileIdx})
%      disp(srcPath);
       disp("Copy file successfull");
end
%% Replacing origins files (transformation matrix) %%
 subs_trans_mat = transpose(double(origin_files_removed_suffic)); 
 
% The following 2 lines should be checked if Torben sais "yes" 
% .........................................................
subs_trans_mat(subs_trans_mat == 58) = [];
subs_trans_mat(subs_trans_mat == 76) = [];
% .........................................................
 
for sub_trans_mat = subs_trans_mat                                                             % subject loop
 directories.sdir_trans_mat = sprintf('s%02d',sub_trans_mat);   % subject specific directory
 
P_orig = spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir_trans_mat,folders),'2022Origin_.*\.nii$'); 
P_moco = spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir_trans_mat,folders),'sSubjectNo.*\.nii$');                                                                             'MP2RAGE_rekonstrueret_og_motioncorrected_offline';
M = spm_get_space(P_orig);      % Take the transformation matrix fra P_orig
spm_get_space(P_moco, M);     % Replace transformation matricen fra P_moco with the one i P_orig
%  disp("Matrix replaced");
disp(sub_trans_mat)
end
disp("Conversion was finished successfully")
