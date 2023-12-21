%% Visual screening of image disturbances

  subs = [3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 52 53 55 56 57 59 60 61 63 64 65 66 67 68 69 70 71 73 74 75 77 78]; 
  miss.mri.dat = [1 2 21 50 51 58 72 76 54 62]; % preparation for writing csv files with these codes
%% Directories and folders %%

directories.rdir = fileparts(pwd);  % root directory
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
                                                                 % TR in seconds
folders = {'structural'}; % {'BOLD'; 'fieldmaps';'structural'};   %{'015FATNAVS_2022'};    %   {'FATNAVS_origin'};    %                      % folders for analysis   {'BOLD'; 'fieldmaps'; 'Structural'};       

for sub = subs                                                             % subject loop
    
    directories.sdir = sprintf('s%02d',sub);                                % subject specific directory
    
%% See image by image based on pressing a key
    for fol = 1:length(folders)
        clear matlabbatch
        matlabbatch{1}.spm.util.disp.data = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,folders{fol}),'-000192.nii$')};
            pause; %  press any key to continue each time "pause" is reached.
            disp(sub); % display variable in command window
        spm_jobman('run', matlabbatch);
    end
end
