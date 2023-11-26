
# Load the data from Excel file
file <- './MRI_results/Extracted_ROIs_sbm/Data_for_Will/xlsx_with_ROI_atlases_merged_Schaefer2018_600Parcels.xlsx'
dat_to_test <- readxl::read_excel(file) %>% relocate(TEQ,.before = 2) 
dat_to_test <- dat_to_test %>% .[2:1808]

# Define the column patterns to iterate over
column_patterns <- c("networks", "depth", "thickness", "gyrification")  # Features to select for the model

# Initialize a list to store models' overall performance
overall_models_performance <- list()                  # Empty list to hold overall model performance
models_coeff <- list() # for models coeffitients
component_loadings <- list() # for models coeffitients

pls_sparse_plots <- list()

# Loop over each pattern
for(pattern in column_patterns) {
  
  print(paste("Running",pattern))
  
  
  dat = dat_to_test  %>% dplyr::select(contains(pattern) | ends_with("TEQ"))  # Select relevant features
  
  # selected_data <- select(pre_sc_data_to_MRI_no_out_cleaned_ML, contains(pattern) | ends_with("TEQ"))  # Select relevant features
  
  # Tuning the model to find the optimal keepX
  splsda_model <- mixOmics::tune.spls(dplyr::select(dat, -TEQ), dat$TEQ,
                                      validation = "Mfold",
                                      folds = 10, 
                                      measure = "R2", 
                                      nrepeat = 3,
                                      ncomp = 1, 
                                      test.keepX = seq(5, 2000, by = 1),
                                      progressBar = TRUE)
  
  # Building the final Sparse PLS model with the determined optimal keepX
  final_spls_model <- mixOmics::spls(dplyr::select(dat, -TEQ), dat$TEQ, 
                                     ncomp = 1,
                                     max.iter = 2000,
                                     keepX = splsda_model$choice.keepX,
  )
  
  # Predicting with the final model
  predicted_values <- predict(final_spls_model, newdata = dplyr::select(dat, -TEQ))
  
  # Saving coef from each modality for plotting purpouses
  models_coeff[[pattern]] <-  predicted_values$B.hat %>% 
    as.data.frame() %>% 
    as.matrix() %>%
    as_tibble(rownames = "Neural_area") %>% 
    rename(Regression_coeffitient = Y.dim1) %>%
    mutate(Regression_coeffitient = round(Regression_coeffitient, digits = 6)) %>%
    mutate(Regression_coeffitient = sort(desc(Regression_coeffitient))) 
  
  # Saving component loadings 
  component_loadings[[pattern]] <- final_spls_model$loadings$X %>% 
    as_tibble(rownames = "Neural_area") 
  
  # Assuming the predictions are in the first slice of the first dimension of the 'predict' array
  actual_predicted_values <- predicted_values$predict[, 1, 1]
  
  # Calculating R squared
  observed_values <- dat$TEQ
  ss_total <- sum((observed_values - mean(observed_values))^2)
  ss_residual <- sum((observed_values - actual_predicted_values)^2)
  r_squared <- 1 - (ss_residual / ss_total)
  r_squared
  
  dat_gg <- data.frame(Actual = dat$TEQ, Fitted = actual_predicted_values)
  pls_sparse_plots[[pattern]] <- ggplot(dat_gg, aes(x = Actual, y = Fitted)) +
    geom_point() +
    geom_smooth(method = lm, color = "blue", se = FALSE) +
    labs(x = 'Actual', y = 'Fitted', title = sprintf('R-squared = %1.2f', r_squared)) +
    theme_minimal() +
    theme(panel.grid.major = element_line(color = "grey80"))
  
  
  overall_models_performance[[pattern]] <- r_squared
  

}
#.........................................................................

# spls_model <- spls::spls(y = dat$TEQ, x = select(dat, !"TEQ"), eta = c(0.5),K = 5)
# predicted_values <- spls::predict.spls(spls_model, fit.type="response")
# caret::R2(predicted_values, dat$TEQ)