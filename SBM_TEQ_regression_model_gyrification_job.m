%-----------------------------------------------------------------------
% Job saved on 13-Nov-2021 22:07:09 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
% Building regression model - crating .M file
%-----------------------------------------------------------------------
% Import of the TEQ scores
wholecontent = fileread('paths_to_df_imgs\dses.scores.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
dses.score = str2double(linestokeep);
dses.score = rmmissing(dses.score);

% Import of age 
wholecontent = fileread('paths_to_df_imgs\ages.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
Age = str2double(linestokeep);
Age = rmmissing(Age);

% Import of Gender 
wholecontent = fileread('paths_to_df_imgs\Gender.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
Gender = str2double(linestokeep);
Gender = rmmissing(Gender);

% Import of Education 
wholecontent = fileread('paths_to_df_imgs\Education.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
Education = str2double(linestokeep);
Education = rmmissing(Education);

% Import of Family_status 
wholecontent = fileread('paths_to_df_imgs\Family_status.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
Family_status = str2double(linestokeep);
Family_status = rmmissing(Family_status);

% Import of Religiosity 
wholecontent = fileread('paths_to_df_imgs\Religiosity.txt');
lines = strsplit(wholecontent, '\n')';
linestokeep = lines(1:end);
Religiosity = str2double(linestokeep);
Religiosity = rmmissing(Religiosity);

% Import of paths
wholecontent = fileread('paths_to_df_imgs\regress.sbm.gyrif.txt');
img_paths = rmmissing(wholecontent);
img_paths = strsplit(wholecontent, '\n')';
img_paths = rmmissing(img_paths);

matlabbatch{1}.spm.stats.factorial_design.dir = {fullfile(pwd,'regression_gyrification_dir')};
matlabbatch{1}.spm.stats.factorial_design.des.mreg.scans = [img_paths];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(1).c = [dses.score];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(1).cname = 'TEQ';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(1).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(2).c = [Age];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(2).cname = 'Age';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(2).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(3).c = [Gender];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(3).cname = 'Gender';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(3).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(4).c = [Education];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(4).cname = 'Education';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(4).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(5).c = [Family_status];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(5).cname = 'Family_status';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(5).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(6).c = [Religiosity];
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(6).cname = 'Religiosity';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov(6).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.des.mreg.incint = 1;
matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
