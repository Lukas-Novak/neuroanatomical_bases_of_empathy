 # Results
   -  Prior to conducting primary exploratory and confirmatory analyses in this study, we conducted supplementary analyses, the results of which are summarized below. These analyses were not used in the main manuscript as they were not relevant to the main aims of the manuscript, but we report them here for transparency. 

   **VBM regression analyses**
   - [First regression (MRI_VBM_full_results) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_vbm/MRI_results_full/MRI_VBM_full_results.m):
      - Independent varibles: TEQ, Age, Gender, TIV
      - No significant relationship was found
      
  - **SBM regression analyses**
      - [First SBM regression (MRI_results_full) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full/MRI_SBM_results_full.m):
        - Independent varibles: TEQ, Age, Gender
        - No significant relationship was found
      - [Second SBM rebression (MRI_results_full_no_FWE) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full_no_FWE/MRI_SBM_results_full_no_FWE.m):
        - number of significant associations found
        - as this threshold was too high - likely producing a lot of false positives, we decreased it to `0.001` level
      - [Third SBM rebression (MRI_results_full_no_FWE_decreased_treshold) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full_no_FWE_decreased_treshold/MRI_results_full_no_FWE_decreased_treshold.m):
        - only fiew areas remained significant
        - This is a final product of Exploratory analysis 
        - In order to make results more interpretable, there was need to convert results to correlation coefficient. For this               reason, unline in all other previous analyses, we did not use F-contrasts but T-contrasts instead. 
        - After switching to T-contrast assuming positive effect between empathy and cortical thickness
        (`matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [0 0 0 1]`) no significant results were obtained.
        [MRI_results_full_t_plus_contrast](.MRI_results/MRI_results_sbm/MRI_results_full_t_plus_contrast/MRI_results_full_t_plus_contrast.m)  As it was
        possible that instead of positive correlation there is a negative correlation between cortical thickness and empathy, we
        changed contrast assuming negative relationship (`matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [0 0 0 -1]`).
        After this step, many significant associations emerged. 
  
<!-- 8. Results reporting
   - a) after all previous steps are finished, the following file can be runned: `asd_allocentric_memory_vmb.R` and all tables and statistical calculations should be performed. However, it is important to note, that the only procedure which is not automated is **creation of figures**. This has to be done manually inside cat12 toolbox under: Results presentation → Surface overlay.  -->