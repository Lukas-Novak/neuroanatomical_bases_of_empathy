%-----------------------------------------------------------------------
% Setting environmental variables
subs = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'))'; % this sign: '; is very important here
directories.rdir = fileparts(pwd);  % root directory
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
folders = {'structural'};           % folders for analysis    
%-----------------------------------------------------------------------

%%  Smoothing of VBM data
%-----------------------------------------------------------------------
% Job saved on 24-July-2023 16:33:23 by cfg_util (rev $Rev: 7345 $)
%-----------------------------------------------------------------------
for sub = subs                                                             % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
matlabbatch{1}.spm.spatial.smooth.data = {spm_select('FPList',fullfile(directories.rdir,directories.wdir,directories.sdir,"\derivatives\CAT12.8.1_2000\mri\"),'^mwp1.*')};
matlabbatch{1}.spm.spatial.smooth.fwhm = [6 6 6];
matlabbatch{1}.spm.spatial.smooth.dtype = 0;
matlabbatch{1}.spm.spatial.smooth.im = 0;
matlabbatch{1}.spm.spatial.smooth.prefix = 's';
spm_jobman('run', matlabbatch);
disp(["Smoothing comlete in subject:" sub]);
    end
end

%%%%%%%%%%%%%%%%%%%%%%%
% Thus step was done in ASD study to pair strctural data with Behavioral
% and it is not necessary to do it there 
%%%%%%%%%%%%%%%%%%%%%%%
% Define the filename
filename = 'code_subs_MRI_dat_have.txt';

% Open the text file for writing
fileID = fopen(filename, 'w');
disp(['Opening file ' filename ' for writing...']);

% Check if 'subs' is a row vector, if not, transpose it
if size(subs, 1) > 1
    subs = subs';
    disp('Transposing the cell array to ensure it''s a row vector...');
end

% Begin writing to the file
disp('Starting to write data to the file...');

% Iterate through each element in the cell array and write to the file
for i = 1:length(subs)
    fprintf(fileID, '%s\n', subs{i});
    disp(['Writing element ' num2str(i) ' of ' num2str(length(subs)) ' to the file...']);
end

% Close the file after writing
fclose(fileID);
disp(['File writing complete. ' filename ' has been saved.']);

% Copy the file to the desired directory
destination = fullfile(directories.rdir, "Data/MRI_data", filename);
copyfile(filename, destination);
disp(['File ' filename ' has been copied to ' destination '.']);

delete ("code_subs_MRI_dat_have.txt")
%%%%%%%%%%%%%%%%%%%%%%%

%% Estimating TIV of VBM data
%-----------------------------------------------------------------------
% Job saved on 24-Jul-2023 16:43:20 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
%% Estimating TIV of VBM data

% reading data from study subjects who are having valid both MRI and
% behavioral data
subs_behavioral = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'));

% Initialize an array to store TIV values for each subject
tivValues = zeros(size(subs_behavioral));

% name of file to which TIV will be saved
TIV_file_name = 'TIV_empathy_structural.txt';

% directories.sdir = sprintf('s%02d',sub); 

for subIdx = 1:numel(subs_behavioral) % subject loop
    sub = subs_behavioral(subIdx);
    directories.sdir = sub; % subject specific directory
    
    for fol = 1:numel(folders)
        clear matlabbatch
        
        % Job saved on 24-Jul-2023 16:43:20 by cfg_util (rev $Rev: 7345 $)
        % spm SPM - SPM12 (7771)
        % cfg_basicio BasicIO - Unknown
        %-----------------------------------------------------------------------
        matlabbatch{1}.spm.tools.cat.tools.calcvol.data_xml = {spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, '\derivatives\CAT12.8.1_2000\report\'), 'xml.*')};
        matlabbatch{1}.spm.tools.cat.tools.calcvol.calcvol_TIV = 1;
        matlabbatch{1}.spm.tools.cat.tools.calcvol.calcvol_savenames = 0;
        matlabbatch{1}.spm.tools.cat.tools.calcvol.calcvol_name = TIV_file_name;
        spm_jobman('run', matlabbatch);
        
        % Read the TIV value from the file
        tivValue = dlmread(TIV_file_name);
        tivValues(subIdx) = tivValue(end); % Get the last value from the file
        
        disp(["TIV estimated for subject:" sub]);
    end
end

% Write only the TIV values to the file in a single column
dlmwrite(TIV_file_name, tivValues, 'delimiter', '\n');

% copy to appropriate file
disp("Saving TIV file in aggregated MRI data");
copyfile(TIV_file_name, fullfile(directories.rdir,"Data/MRI_data/aggregated_MRI_data",TIV_file_name))

% removing of redundat file 
disp("removing TIV file");
delete (TIV_file_name)

%% Extraction of ROIs VBM
%-----------------------------------------------------------------------
% Job saved on 27-Jul-2023 15:51:06 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% setting paths
file_path_to_ROI = fullfile(directories.rdir, '\MRI_results\Extracted_ROIs_vbm\');
path_to_ROI_directory = {file_path_to_ROI};

% Initialize a cell array to store paths for all subjects
all_subject_paths_ROI = cell(numel(subs_behavioral), 1);

for subIdx = 1:numel(subs_behavioral) % subject loop
    sub = subs_behavioral(subIdx);
    directories.sdir = sub; %subject specific directory
    path_to_smwp1_images = spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, '\derivatives\CAT12.8.1_2000\label\'), 'catROI_', '.xml');
    % Store the path in the cell array
    all_subject_paths_ROI{subIdx} = path_to_smwp1_images;
    %disp(["Path saved for subject", sub]);
end

clear matlabbatch
matlabbatch{1}.spm.tools.cat.tools.calcroi.roi_xml = all_subject_paths_ROI;
matlabbatch{1}.spm.tools.cat.tools.calcroi.point = ',';
matlabbatch{1}.spm.tools.cat.tools.calcroi.outdir = path_to_ROI_directory;
matlabbatch{1}.spm.tools.cat.tools.calcroi.calcroi_name = 'ROI';
spm_jobman('run', matlabbatch)



%% Calculation of mean surface values for surface data
%-----------------------------------------------------------------------
%-----------------------------------------------------------------------
% Job saved on 19-Oct-2023 23:37:54 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
% (~(contains(subs, '2990B') | contains(subs, '2932B') | contains(subs, '2986B')))                                                             
for sub = subs                                                             % subject loop
     directories.sdir = sub;                                % subject specific directory
    for fol = 1:numel(folders)
clear matlabbatch
    matlabbatch{1}.spm.tools.cat.stools.surf2roi.cdata = {cellstr(spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, "\derivatives\CAT12.8.1_2000\surf\"), '^lh\.(depth|gyrification|thickness)(?!.*resampled).*(iso|iso_)$'))};
matlabbatch{1}.spm.tools.cat.stools.surf2roi.rdata = {
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_100Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_200Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_400Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.Schaefer2018_600Parcels_17Networks_order.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_DK40.freesurfer.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_HCP_MMP1.freesurfer.annot'
                                                      'C:\Program Files\MATLAB\R2021a\spm12\toolbox\cat12\atlases_surfaces\lh.aparc_a2009s.freesurfer.annot'
                                                      };
spm('defaults', 'PET');
spm_jobman('run', matlabbatch);
      disp(["Extraction of surface ROIs in subject:" sub]);
    end
end

%% Exporting ROI surface data for external analysis
%-----------------------------------------------------------------------
%-----------------------------------------------------------------------
% Job saved on 23-Oct-2023 16:48:25 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------

% Initialize a cell array to store paths for all subjects
all_subject_paths_ROI_sbm = cell(numel(subs_behavioral), 1);

for subIdx = 1:numel(subs_behavioral) % subject loop
    sub = subs_behavioral(subIdx);
    directories.sdir = sub; %subject specific directory
    path_to_smwp1_images_sbm = spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, '\derivatives\CAT12.8.1_2000\label\'), 'catROIs_', '.xml');
    % Store the path in the cell array
    all_subject_paths_ROI_sbm{subIdx} = path_to_smwp1_images_sbm;
    %disp(["Path saved for subject", sub]);
end

clear matlabbatch
matlabbatch{1}.spm.tools.cat.tools.calcroi.roi_xml = all_subject_paths_ROI_sbm;
matlabbatch{1}.spm.tools.cat.tools.calcroi.point = '.';
matlabbatch{1}.spm.tools.cat.tools.calcroi.outdir = {fullfile(directories.rdir, '\MRI_results\Extracted_ROIs_sbm')};
matlabbatch{1}.spm.tools.cat.tools.calcroi.calcroi_name = 'ROI';
spm_jobman('run', matlabbatch);
