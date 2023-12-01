## ----setup, include = FALSE-------------------------------------------------------------------
# installed.packages("dplyr")
# install.packages("knitr")
library(dplyr)
library(stringr)
library(tidyverse)
library("papaja")
library(Routliers)

r_refs("r-references.bib")


## ----analysis-preferences---------------------------------------------------------------------
# Seed for random number generation
set.seed(42)
knitr::opts_chunk$set(cache.extra = knitr::rand_seed)


## ----loading and recoding of Town Square dataset, include=FALSE-------------------------------
# loading only sheets which starts with a letter and are followed by number 
sheets = readxl::excel_sheets(path = "Data/MRI_task_data/ASD_TownSquare_Scoring3-6trials.xlsx") %>% 
  stringr::str_subset(string = ., pattern = "^[:letter:]+[:digit:]")

# creating empty list
dat <- list()

# making list from sheets containing participants data from behavioral task
for (i in sheets) {
  dat[[i]] <- readxl::read_excel(path = "Data/MRI_task_data/ASD_TownSquare_Scoring3-6trials.xlsx",
                  range = "A1:O73",
                  sheet = i)
}

# converting list to a tibble object
dat.long <- dplyr::bind_rows(dat, .id = "Code") 


# loading "Totals" sheet separatelly
to_merge <- readxl::read_excel(
    path = "Data/MRI_task_data/ASD_TownSquare_Scoring3-6trials.xlsx", sheet = "Totals", col_names = TRUE) %>%
  .[1:9] %>% 
  rename(Group="0=HC, 1=PT") %>% 
  mutate(Group = recode_factor(Group,
                               "0" = "HC",
                               "1" = "PT")) %>% 
  janitor::row_to_names(row_number = 1) 

# renaming Age
colnames(to_merge)[3] <- "Age"

# removing irrelevant columns and renaming  
to_merge <- to_merge %>%
  rename(Code = ID) %>% 
  select(!c("Same_3", "Same_6", "Shift_3", "Shift_6")) %>% 
  rename(Group = `3`) %>% 
  relocate(Group, .after = "Age")

# joining "Totals"sheet with the data from all respondents
joined.df <- full_join(dat.long, to_merge) %>% 
  mutate(Age = as.numeric(Age)) %>% 
  rename("Long_text_result" = "...5",
         "Reaction_time_seconds" = "...2")


## ----Checking whether values were correctly calculated----------------------------------------
#............................................................................
# creating sums of correct answers across part A and part B separately 
#............................................................................
joined.df <- joined.df %>% 
  group_by(Code) %>%
  # https://stackoverflow.com/questions/66741290/sumifs-and-countifs-equivalent-in-r
  mutate(
    # Part A
    Same_view_3_trials_n_correct_A = sum(ACC[TYPE_CONC %in% "SAME_3_A"]),
    Shifted_view_3_trials_n_correct_A = sum(ACC[TYPE_CONC %in% "SHIFTED_3_A"]),
    Same_view_6_trials_n_correct_A = sum(ACC[TYPE_CONC %in% "SAME_6_A"]),
    Shifted_view_6_trials_n_correct_A = sum(ACC[TYPE_CONC %in% "SHIFTED_6_A"]),
    # Part B
    Same_view_3_trials_n_correct_B = sum(ACC[TYPE_CONC %in% "SAME_3_B"]),
    Shifted_view_3_trials_n_correct_B = sum(ACC[TYPE_CONC %in% "SHIFTED_3_B"]),
    Same_view_6_trials_n_correct_B = sum(ACC[TYPE_CONC %in% "SAME_6_B"]),
    Shifted_view_6_trials_n_correct_B = sum(ACC[TYPE_CONC %in% "SHIFTED_6_B"])) %>% 
  ungroup()

joined.df <- joined.df %>% 
  group_by(Code) %>% 
  rowwise() %>% 
  mutate(
    #....................................................................................
    # creating sums of correct answeres across all trials length (3,6)
    #....................................................................................
    # Correct across trial length (3)
    Same_view_3_trials_n_correct_A_B = sum(Same_view_3_trials_n_correct_A + Same_view_3_trials_n_correct_B),
    Shifted_view_3_trials_n_correct_A_B =  sum(Shifted_view_3_trials_n_correct_A + Shifted_view_3_trials_n_correct_B),
    # Correct across trials length (6)
    Same_view_6_trials_n_correct_A_B = sum(Same_view_6_trials_n_correct_A + Same_view_6_trials_n_correct_B),
    Shifted_view_6_trials_n_correct_A_B = sum(Shifted_view_6_trials_n_correct_A + Shifted_view_6_trials_n_correct_B),
    # correct across two length trials i.e. 9 
    Same_view_9_trials_n_correct_A_B = sum(Same_view_3_trials_n_correct_A_B + Same_view_6_trials_n_correct_A_B),
    Shifted_view_9_trials_n_correct_A_B = sum(Shifted_view_3_trials_n_correct_A_B + Shifted_view_6_trials_n_correct_A_B)
    ) 

#...................................................................................
#  Calculating percent correct
#...................................................................................
joined.df <- joined.df %>% 
  group_by(Code) %>% 
  mutate(
    # Part A
    Same_view_3_trials_perc_correct_A = (Same_view_3_trials_n_correct_A/(sum(length(TYPE_CONC[TYPE_CONC %in% "SAME_3_A"])))*100),
    Shifted_view_3_trials_perc_correct_A = (Shifted_view_3_trials_n_correct_A/(sum(length(TYPE_CONC[TYPE_CONC %in% "SHIFTED_3_A"])))*100),
    Same_view_6_trials_perc_correct_A = (Same_view_6_trials_n_correct_A/(sum(length(TYPE_CONC[TYPE_CONC %in% "SAME_6_A"])))*100),
    Shifted_view_6_trials_perc_correct_A = (Shifted_view_6_trials_n_correct_A/(sum(length(TYPE_CONC[TYPE_CONC %in% "SHIFTED_6_A"])))*100),
    # Part B
    Same_view_3_trials_perc_correct_B = (Same_view_3_trials_n_correct_B/(sum(length(TYPE_CONC[TYPE_CONC %in% "SAME_3_B"])))*100),
    Shifted_view_3_trials_perc_correct_B = (Shifted_view_3_trials_n_correct_B/(sum(length(TYPE_CONC[TYPE_CONC %in% "SHIFTED_3_B"])))*100),
    Same_view_6_trials_perc_correct_B = (Same_view_6_trials_n_correct_B/(sum(length(TYPE_CONC[TYPE_CONC %in% "SAME_6_B"])))*100),
    Shifted_view_6_trials_perc_correct_B = (Shifted_view_6_trials_n_correct_B/(sum(length(TYPE_CONC[TYPE_CONC %in% "SHIFTED_6_B"])))*100)
    ) %>% 
  ungroup()

#...................................................................................
#  Calculating means of percent correct across trials and A, B parts
#...................................................................................
joined.df <- joined.df %>% 
  group_by(Code) %>% 
  rowwise() %>% 
  # Same view mean percent correct
  mutate(
    Same_view_3_trials_mean_perc_correct_A_B = mean(c(Same_view_3_trials_perc_correct_A, Same_view_3_trials_perc_correct_B), na.rm = T),
    Same_view_6_trials_mean_perc_correct_A_B = mean(c(Same_view_6_trials_perc_correct_A, Same_view_6_trials_perc_correct_B), na.rm = T),
  # Shifted view mean percent correct
    Shifted_view_3_trials_mean_perc_correct_A_B = mean(c(Shifted_view_3_trials_perc_correct_A, Shifted_view_3_trials_perc_correct_B), na.rm = T),
    Shifted_view_6_trials_mean_perc_correct_A_B = mean(c(Shifted_view_6_trials_perc_correct_A, Shifted_view_6_trials_perc_correct_B), na.rm = T),
  # Calculation of the mean percentages correct across Same and Shifted view
      Same_view_3_6_mean_perc_correct = mean(c(Same_view_3_trials_mean_perc_correct_A_B, Same_view_6_trials_mean_perc_correct_A_B), na.rm = T),
      Shifted_view_3_6_mean_perc_correct = mean(c(Shifted_view_3_trials_mean_perc_correct_A_B, Shifted_view_6_trials_mean_perc_correct_A_B), na.rm = T)
  ) %>% 
  ungroup()

# Data without duplicate rows and with numberical variables
data.agregated <- joined.df %>% 
  group_by(Code) %>%
  mutate(Group = as.numeric(Group)) %>% 
  select(-ACC) %>% 
  summarise(across(where(is.numeric), mean)) %>% 
    mutate(Group = recode_factor(Group,
                               "1" = "Kontrol",
                               "2" = "Case")) 

# this indicates that values from the excel data and R are identical
#.......................................................................
# joined.df %>% 
#   mutate(across(ends_with("_totals"), ~as.numeric(.))) %>% 
#   group_by(Code) %>%
#   summarise(across(where(is.numeric), mean)) %>% 
#   select(ends_with(c("Code","_totals","Same_view_3_6_mean_perc_correct","Shifted_view_3_6_mean_perc_correct"))) %>% 
#   mutate(agree1 = Same_view_3_6_mean_perc_correct == Same_totals,
#          agree2 = Shifted_view_3_6_mean_perc_correct == Shift_totals) %>% 
#   drop_na() %>% 
#   summarise(across(ends_with(c("agree1","agree2")), sum)) 


## ----loading and checking MRI data------------------------------------------------------------
# saving paths from MRI data
MRI_data_paths <- list.dirs(paste0(getwd(),"/Data/MRI_data"))

# selecting only directories containing word "structural"
MRI_data_structural <- str_subset(string = MRI_data_paths, pattern = "s+[:digit:]+[:digit:]+/structural") %>% 
    str_extract(string = ., pattern = "s+[:digit:]+[:digit:]")

# checking directories which does not contain word "structural" 
MRI_data_paths %>% 
  str_subset(pattern = paste0(MRI_data_structural,collapse = "|"), negate = T)


## ----loading of behavioral dataset and merging with aggregated Town-Square dataset------------
source("Supplementary_scripts/OP914BiologiskeMekan_R_2022-10-26_1418_EN.R")

# Merging datasets
data.merged <- data %>% 
  rename(Code = record_id) %>% 
  mutate(Code = str_c("s00", Code)) %>% 
  full_join(data.agregated) %>% 
  # homogenization of Group variable - it differs in terms of missing values across datasets
  mutate(across(ends_with(c("group.factor","Group")), ~as.numeric(.)),
         Group_merged = coalesce(group.factor, Group),
         Group_merged = recode_factor(Group_merged,
                                      
                                      "1" = "Healthy",
                                      "2" = "ASD")
         ) %>% 
  select(-Group,-group.factor) %>% 
  rename(Group = Group_merged)


## ----cleaning of behavioral dataset-----------------------------------------------------------
 data.merged <- data.merged %>% 
  mutate(across(starts_with("wisc_bup_"), ~str_replace_all(., "[?]", "." ))) %>% 
  mutate(across(starts_with("wisc_bup_"), ~str_replace_all(., ",", "." ))) %>% 
  mutate(across(starts_with("wisc_bup_531"), ~str_replace_all (., "\\.$", ""))) %>% 
  mutate(across(starts_with("wisc_bup_"), ~as.numeric(.)),
         Shifted_controlled_for_same = (Shifted_view_3_6_mean_perc_correct - Same_view_3_6_mean_perc_correct),
         Overall_spatial_processing = (Shifted_view_3_6_mean_perc_correct + Same_view_3_6_mean_perc_correct),
         ) 


## ----loading of behavioral dataset and merging------------------------------------------------
wisc.vars <- data.merged %>% select(starts_with(c("cog_wisc","Shifted_controlled"))) %>% 
  select(!contains("notes")) %>% 
  as_tibble()


for (i in seq_along(wisc.vars)) {
  print(
    ggplot(data = data.merged, 
           aes(x = .data[[names(wisc.vars)[i]]],
               y = Shifted_controlled_for_same)) +
    geom_point()+
  geom_smooth()+
 #ggtitle(names(wisc.vars)[i])
  ggtitle(label(wisc.vars[i]))
  )
}

 # data.merged %>%
 #  group_by(Code) %>%
 #  summarise(across(where(is.numeric),mean)) %>%
 #  ggplot(aes(y = Same_view_3_6_mean_perc_correct,
 #             x = cog_wisc_ai))+
 #  geom_point()+
 #  geom_smooth()

# cor.test(data.merged$Shifted_view_3_6_mean_perc_correct, 
#          data.merged$wisc_bup_wisc_bup_529529, method = "spearman", continuity = T)

data.merged %>% 
  ggplot(aes(x = as.factor(Group), y = wisc_bup_531))+geom_boxplot()


wilcox.test(as.numeric(data.merged$wisc_bup_531) ~ data.merged$Group)


# A_B %>% 
#   mutate(group = as.factor(group)) %>% 
# rstatix::wilcox_test(wisc_bup_531 ~  group)


## ----data cleaning----------------------------------------------------------------------------
  data.merged.cleaned <- data.merged %>% 
  filter(!is.na(Code)) %>% # removing those without code
  filter(!Code == "Total") %>% # filter out Total column
  filter(!is.na(Same_view_3_6_mean_perc_correct)) %>%  # removing participants who did not complete a Town-square task
  filter(!Code %in% c("s0067","s0068")) %>%  # these participants are problematic (non of them responded to correctly to a single item)
  select(-group) 

# per.male_female.s1=table(data.merged.cleaned$Gender)/length(data.merged.cleaned$Gender) 


## ----Sample 1 accuracy screening, eval=FALSE, include=FALSE, paged.print=FALSE----------------
## data.merged.cleaned %>% summary()
## # overall, there seems to be no problems with primary variables used for experiment


## ----outliers screening Sample 1, include=FALSE-----------------------------------------------
# calculating MAD 
out_MAD.1.dat.same=outliers_mad(data.merged.cleaned$Same_view_3_6_mean_perc_correct, b = 1.4826,threshold = 2.5, na.rm = T) # no outliers here

out_MAD.1.dat.shifted=outliers_mad(data.merged.cleaned$Shifted_view_3_6_mean_perc_correct, b = 1.4826,threshold = 2.5, na.rm = T) # one outlier

# data.merged.cleaned %>% dplyr::filter(Shifted_view_3_6_mean_perc_correct %in% out_MAD.1.dat.shifted$outliers) %>% view()


## ----missing data analysis Sample 1, eval=FALSE, include=FALSE, results='hide'----------------
## data.merged.cleaned %>% select(ends_with("3_6_mean_perc_correct")) %>%  is.na() %>% table
## # data.merged.cleaned: it was revealed that there are no missing data in the Town-square task


## ----multivariate normality Sample 1, message=FALSE, warning=FALSE, include=FALSE-------------
# MULTIVARIATE NORMALITY 
# ODSIS
multvar.norm.rep <-  QuantPsyc::mult.norm(select(data.merged.cleaned, ends_with(c("3_6_mean_perc_correct"))))
#multvar.norm.rep$mult.test


## ----Homoscedasticity_and_other_assumptions Sample 3, include=FALSE---------------------------
# fake regression 
random=rchisq(nrow(data.merged.cleaned), 5) # generate random data
fake_regres=lm(random~., data= data.merged.cleaned %>% select(ends_with(c("Shifted_controlled_for_same", "Age","cog_wisc_ai")))) # run fake regression
# run diagnostics plots 
# plot(fake_regres) 
# testing homogenity of variances
bp.t.1 = car::ncvTest(fake_regres) # homogeneity of variances can be assumed 
# bp.t.1=lmtest::bptest(fake_regres) 


## ---------------------------------------------------------------------------------------------
data.merged.cleaned  %>%  ggbetweenstats(x = Group, y = Shifted_view_3_6_mean_perc_correct, pairwise.comparisons = T,pairwise.display = "all")


## ---------------------------------------------------------------------------------------------
data.merged.cleaned  %>% select(Group,cog_wisc_fi) %>% as.matrix() %>% as_tibble() %>%  mutate(cog_wisc_fi = as.numeric(cog_wisc_fi)) %>% ggbetweenstats(x = Group, y = cog_wisc_fi, pairwise.comparisons = T,pairwise.display = "all")


## ---------------------------------------------------------------------------------------------
data.merged.cleaned  %>% select(Group,cog_wisc_pri) %>% as.matrix() %>% as_tibble() %>%  mutate(cog_wisc_pri = as.numeric(cog_wisc_pri)) %>% ggbetweenstats(x = Group, y = cog_wisc_pri, pairwise.comparisons = T,pairwise.display = "all")


## ----Homoscedasticity_and_other_assumptions Sample 2, include=FALSE---------------------------
# generation of random data
set.seed(57677068)
random_sample=sample.int(24, size = 8)

# selecting random number of respondents from healhy contols
random.helathy <- data.merged.cleaned %>% 
    mutate(random_to_chose = ifelse(Group == 1., 
                                    1:sum(data.merged.cleaned$Group==1),
                                    NA)
    ) %>%
  filter(random_to_chose %in% random_sample | is.na(random_to_chose))

random.helathy %>%
  select(Group, wisc_bup_531, Same_view_3_6_mean_perc_correct) %>%
  filter(if_all(everything(.), ~!is.na(.))) %>% 
  ggplot(aes(y=Same_view_3_6_mean_perc_correct,x=wisc_bup_531))+
  geom_point()+
  geom_smooth() + 
  facet_grid(~Group)

# random.helathy %>% rstatix::cor_test(vars = c("Same_view_3_6_mean_perc_correct","wisc_bup_531"),method = "spearman")


random.helathy2 <- random.helathy %>% 
  filter(Group == "2")

cor.test(random.helathy2$Same_view_3_6_mean_perc_correct,
         random.helathy2$wisc_bup_531, method = "pearson",exact = F, continuity = T)


## ----Homoscedasticity_and_other_assumptions Sample 1, include=FALSE---------------------------
data.merged.cleaned %>%
  ggplot(aes(y=Shifted_view_3_6_mean_perc_correct,x=wisc_bup_531))+
  geom_point()+
  geom_smooth() +
  facet_grid(~Group)

data.merged.cleaned %>% rstatix::cor_test(vars = c("Shifted_view_3_6_mean_perc_correct","wisc_bup_531"),method = "spearman")

cor.test(data.merged.cleaned$Shifted_view_3_6_mean_perc_correct,
         data.merged.cleaned$wisc_bup_531, method = "spearman",exact = F, continuity = T)


## ----multilevel model of Allocentric memory performance and ASD-------------------------------

ppa_post_vs_follow_up_6_ODSIS <- nlme::lme(
  Shifted_view_3_6_mean_perc_correct ~ Group + Age + cog_wisc_ai,
  method="REML",
  na.action = "na.omit",
  random= list(~1|Code), # when post_vs_baseline was set as a random effect no p-value was calculated
  data = data.merged.cleaned
)

ppa_post_vs_follow_up_6_ODSIS %>% summary()


## ----Exporting of codes having both behavioral and nural data, include=FALSE------------------
# reading codes to which we do have valid MRI data
code_subs_MRI_dat <- read.table("./Data/aggregated_MRI_data/code_subs_MRI_dat_have.txt") %>% 
  as_tibble() %>% 
  rename("Code" = "V1") %>% 
  mutate(Code = str_c("s00",Code))

# creating dataset that will contains data from participants which are having valid MRI data
data.merged.cleaned_with_MRI_codes <- data.merged.cleaned %>% 
  filter(Code %in% code_subs_MRI_dat$Code) %>% 
  arrange(Code) # ARRANGE is very important here because data are merged with this dataset in subsequent steps based on code sequence!

# export of codes having both MRI and behavioral data to Matlab for statistical analysis
data.merged.cleaned_with_MRI_codes %>% 
  mutate(Code = str_replace(Code, "s00", "")) %>%
  select(Code) %>% 
  write.table("./Data/code_subs_MRI_dat_have.txt",row.names = FALSE, col.names = FALSE,quote = FALSE)


## ----export of controlling ariables-export of age, matrix score, memory score-----------------
# control variables to filter
vars_to_export <- c("Age","cog_wisc_ai","Shifted_view_3_6_mean_perc_correct")

for (i in seq_along(vars_to_export)) {
  write.table(
    data.merged.cleaned_with_MRI_codes[vars_to_export[i]] %>%
      mutate_all(~str_replace_na(., "NaN")), 
    file = paste0(getwd(),"/Data/aggregated_behavioral_data/",names(data.merged.cleaned_with_MRI_codes[vars_to_export[i]]),".txt"),
    row.names = FALSE,
    eol = "\n",
    quote = FALSE,
    col.names = FALSE)
}


## ----merging TIV with data for ROI analysis---------------------------------------------------
data.merged.cleaned_with_MRI_codes <- data.merged.cleaned_with_MRI_codes %>% 
  bind_cols(read.table("./Data/aggregated_MRI_data/TIV_allocentric_asd.txt", header = FALSE, col.names = "TIV")) 

