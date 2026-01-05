Dear Editor, dear Reviewers,

Thank you for forwarding the Reviewers’ comments and for the opportunity to revise our manuscript entitled “Predicting the degree of trait emotional empathy from cortical features using Surface-Based Morphometry”. In the following responses, we address each point made by the Editor and Reviewers with an indication of where it has led to a modification in the manuscript, including ‘Track changes’ in the revised manuscript. Modified or new text in the manuscript that was copied into the List of Changes is represented in bold.

**Editor’s comments:**

**E1.1:** In-house editorial comment: To aid our readers, and to maximise the accessibility of your manuscript, the title should have a clear, precise scientific meaning and should not contain a colon. Where possible, the title should be read as one concise sentence. Please could you re-write the title ensuring that it is informative and appropriate.

**Response:** We thank the Editor for this suggestion. We have rewritten the title to be more concise and informative: "Predicting the degree of trait emotional empathy from cortical features using Surface-Based Morphometry".

**Reviewer 1**

**R1.1:** "the topic is significant and innovative..."

**Response:** We appreciate the Reviewer’s recognition of the significance and innovative nature of our research topic.

**R1.2:** Sample Size Issue: The sample size of 62 participants is quite small for conducting machine learning analyses. This limited sample may lead to overfitting of the model, affecting the reliability and generalizability of the results. I recommend increasing the sample size to enhance the robustness of the model and the replicability of the findings.

**Response:** we fully share the Reviewer's concern regarding the sample size. While we understand that a larger sample size would be ideal, we were limited by the available data. Thus, we tried to deal with this limitation in two ways: First, we used ML techniques that are more suitable for small sample sizes, such as Sparse Partial Least Squares Regression (SPLSR). Second, we have used robust cross-validation techniques (Leave-One-Out Cross-Validation, LOOCV) to mitigate the risk of overfitting and ensure the reliability of our results. However, we acknowledge that the sample size is one of the key limitations of our study and thus, we have added a new text in the Limitations section of the Discussion to address this concern: 

Discussion:

"*Our study also has some limitations. First, we used cross-sectional data, prohibiting causal inferences. Second, although our sample size was sufficiently large to detect reported associations, if it would be larger, we could use more complex statistical models (such as neural networks) to make more accurate predictions. Despite this limitation, the use of SPLSR turned out to be effective in extracting key features from the data and providing interpretable results. **However, it is still critical to note that sample size remains one of the largest limitations of the present study, and our findings thus need to be interpreted with great caution**.*"

**R1.3:** ROI Selection Concerns: Among the three regions of interest (ROIs) selected, the anterior cingulate cortex (ACC) does not appear to be correctly positioned. According to relevant literature, this area seems to be closer to the mid-cingulate cortex (MCC). I suggest that the authors reassess the positioning of the ROIs to ensure alignment with current neuroanatomical standards.

**Response:** thanks very much for this insightful comment\! We have reassessed the positioning of the ROIs. The coordinates were taken from Fan et al. (2011). We have clarified in the manuscript that while we used the term ACC based on the meta-analysis, the coordinates might fall into what is anatomically defined as MCC. We have updated the terminology where appropriate, for instance, in the Methods section:

"*The regions of interest (ROI) analysis focused on the two structures: bilateral insula (left: x \= \-42, y \= 18, z \= 0; right: x \= 38, y \= 24, z \= \-2) and the left ACC (x \= \-2, y \= 24, z \= 38). **Coordinates of these two MNI locations were acquired from the meta-analysis of Fan et al. (2011), which showed that neural activity in these two structures was positively associated with state empathy. We acknowledge that, based on some parcellation schemes, the ACC coordinates may fall within the mid-cingulate cortex (MCC).** We used Schafer et al.’s (2018) cortical atlas with 600 parcellations to estimate mean cortical thickness, gyrification, and sulcal depth values in individual brain areas.*"

**R1.4:** Inaccurate Terminology: The term "Neural Area" used in the manuscript is not precise. It would be more appropriate to refer to it as "Cortical Surface Area" to better reflect the content being discussed.

**Response:** thanks for noticing this\! We have replaced the term "Neural Area" with "Cortical Surface Area" throughout the manuscript to better reflect the content.

**R1.5:** Errors in SPLSR Results: The results section of the SPLSR analysis mentions "Medial Wall" as a region, which does not correspond to actual brain tissue. Such terminology could mislead readers into thinking it is a valid brain region. I recommend the authors correct this and ensure that only actual brain tissue regions are discussed.

**Response:** thanks very much for pointing this out\! We have corrected the results section to ensure that "Medial Wall" is not discussed as a valid brain region. We have also updated our analysis code to exclude this region from the SPLSR analysis.

---

**Reviewer 2**

**R2.1:** P.2 *“However, these studies suffer from methodological limitations that limit the interpretability of their results. To overcome these limitations, we used Surface-Based Morphometry (SBM) to investigate the relationship between sulcal depth and empathy for the first time. We also tested several hypotheses based on previous resea”* — Please be more specific as to how sulcal depth overcomes which limitations.

**Response:** thanks very kindly for this point\! We have added a more specific explanation in the Background regarding how sulcal depth overcomes limitations of VBM and cortical thickness measures, specifically regarding partial volume effects and measurement errors. The modified text in the Background now looks as follows: 

"*In contrast to VBM, the SBM is not prone to partial volume effects and allows the extraction of more detailed information about a cortical structure, such as gyrification, depth of sulci, or cortical thickness. **Sulcal depth, in particular, provides a measure of cortical folding that is less susceptible to measurement errors than cortical thickness and may reflect early neurodevelopmental processes](https://www.zotero.org/google-docs/?rxU8Bl)* [(Tung et al., 2025; van der Meer et al., 2021\)](https://www.zotero.org/google-docs/?rxU8Bl)***.** Despite these advantages of the SBM, to the best of our knowledge, there are only two structural studies on trait emotional empathy (Bray et al., 2022; Schmidt et al., 2017\) that used the SBM technique. However, these studies employing the SBM have two notable limitations. First, the authors did not explore if the brain regions, previously linked to empathy in fMRI studies, are actually associated with empathy when examined using the SBM technique. More specifically, previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011\) suggested that the neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy. However, in the two SBM studies, research hypotheses concerning these two regions were not tested.*"

**R2.2:** *"Leve-one-out"* — typo in abstract and awkward writing, not great.

**Response:** thank you very much for noting this\! We have corrected the typo "Leve-one-out" to "Leave-one-out".

**R2.3:** *"The SPLSR revealed that the empathy score could be predicted in 74% of study participants using just the sulcal depth of cortical areas."* — Is this the interpretation??? In 64% of participants prediction was above chance? This is unclear or innacurate.

**Response:** thanks very much for this point\! We apologize for the confusion. We agree that the original phrasing was inaccurate and that reporting the fitted R2 (75%) as the primary result was misleading regarding the model's generalizability. We have revised the Abstract and Results to prioritize the cross-validated explained variance **(Q2 \= 30%)**, which represents the true predictive power on unseen data, while clearly distinguishing it from the in-sample fit (R2 \= 75%).

*"Abstract: The SPLSR revealed that sulcal depth predicted trait emotional empathy on unseen data with a **cross-validated explained variance (Q2) of approximately 30%, whereas the in-sample explained variance (R2) was 75%**."*

*"Results: In more detail, **while the model explained approximately 75% of the variance in empathy scores on the training data (fitted R2)** using sulcal depth and gyrification index, **the leave-one-out cross-validation revealed that the model predicted trait emotional empathy on unseen data with a Q2 of approximately 30%**. Other cortical measures, such as thickness, predicted empathy scores to a lower degree"*

**R2.4:** How did you correct for multiple comparisons?

Response: thanks very kindly for this important methodological question\! We have clarified our approach regarding multiple comparisons in the Methods section. We distinguished between the hypothesis-driven part of the study (ROI analysis) and the data-driven part (Machine Learning). For the ROI analysis, we did not apply a strict correction (e.g., Bonferroni) because we tested a small number of specific, *a priori* hypotheses derived from previous meta-analytic evidence (Fan et al., 2011). For the exploratory whole-brain analysis, we utilized Sparse Partial Least Squares Regression (SPLSR). This multivariate technique circumvents the multiple comparisons problem typical of mass-univariate approaches (like VBM) by reducing data dimensionality into latent components and assessing the model's validity through Leave-One-Out Cross-Validation (LOOCV) rather than individual p-value thresholding. We have added a paragraph explaining this rationale to the Statistical analysis section. 

*Next, we compared sociodemographic groups in their empathy level. Due to the heterogeneity of variances across certain sociodemographic groups, we used robust versions of parametric tests for group comparisons. **Regarding the issue of multiple comparisons, we adopted a two-fold approach. For the ROI analysis, correction was not applied as these tests represented a limited number of specific, a priori hypotheses derived from previous meta-analyses (Fan et al., 2011). For the prediction of empathy from high-dimensional cortical features (whole-brain analysis), we employed a multivariate machine learning framework (SPLSR). Unlike mass-univariate testing, which requires strict correction for the number of voxels/vertices tested, SPLSR handles high-dimensional data by modelling the covariance between predictors and the outcome, with model performance and feature selection validated via Leave-One-Out Cross-Validation (LOOCV) to prevent overfitting.** Finally, our analysis focused on hypothesis testing.*

**R2.5:** *"On new data, 23% of values in empathy score can be predicted using sulcal depth with a precision of approximately one point on the empathy scale."* — This is hard to interpret.

Response: thanks very much for pointing this out\! We agree that the phrasing was ambiguous. We have revised the sentence to clarify that the percentage refers to the **variance explained** (predictive power on unseen data) and the precision refers to the Root Mean Square Error of Prediction (RMSEP). Additionally, after refining our analysis (excluding the medial wall as suggested by another reviewer), the predictive power increased. We have updated the text in both the Abstract and the Results section to reflect the statistical meaning more accurately:

Abstract:  
*The SPLSR revealed that the empathy score could be predicted in 74% of study participants using just the sulcal depth of cortical areas. On new data, **the model explained approximately 30% of the variance in empathy scores using sulcal depth, with a prediction error (RMSEP) of approximately 1.32 points** on the empathy scale.*

Results:  
Cross-validation using LOO further revealed that sulcal depth is superior to gyrification in predicting the degree of empathy on unseen data, where **the model explained approximately 30% of the variance in empathy scores using sulcal depth of cortical areas. Using sulcal depth, empathy can be predicted with a prediction error (RMSEP) of 1.32** **points on the** empathy score (Supplementary Material 1).

**R2.6:** P.3 *"Sulcal depth is superior to cortical thickness in predicting the degree of empathy."* — The way these are reported (thickness vs depth) is so different it is hard to compare them, yet the conclusion rests on their comparison.

**Response:** thanks very much for this insightful comment\! We agree that comparing findings from the ROI analysis directly with the Machine Learning analysis (SPLSR) would be methodologically unsound. However, our conclusion regarding the superiority of sulcal depth is based on the Machine Learning (ML) analysis, where *both* cortical thickness and sulcal depth were analyzed using the exact same framework (SPLSR with LOOCV). In this direct head-to-head comparison within the ML pipeline, sulcal depth yielded higher predictive accuracy (Q2 and R2) than cortical thickness. We have revised the text in the Abstract and Conclusions to explicitly state that this comparison refers to the machine learning results.

Abstract \- Conclusions  
"**In the context of the machine learning analysis,** *sulcal depth is superior to cortical thickness in predicting the degree of empathy. Future studies should focus on how differences in white matter can explain individual differences in empathy."*

Discussion \- Conclusion  
"*Our study provided evidence that **within a predictive machine learning framework, sulcal depth demonstrated higher predictive accuracy for trait emotional empathy compared to cortical thickness**.*"

**R2.7:** *"The former reflects the “The tendency to vicariously experience other individuals’ emotional states” (Albiero et al., 2009)"* — this omits somatosensory and notor experience (e.g. Zaki et al., 2012\)

**Response:** We have updated the definition of emotional empathy to include somatosensory and motor components. And after the modification, the text in the Background looks now as follows:

"*Empathy can be defined as “the drive or ability to attribute mental states to another person/animal, and entails an appropriate affective response in the observer to the other person’s mental state” (Baron-Cohen & Wheelwright, 2004). It is widely acknowledged that empathy consists of two components: a) emotional empathy and b) cognitive empathy. The latter “denotes the ability to take the mental perspective of others, allowing one to make inferences about their mental or emotional states” (Cox et al., 2012). The former reflects the “The tendency to vicariously experience other individuals’ emotional states” (Albiero et al., 2009), **and involves somatosensory and motor representation of other's state (Zaki et al., 2012\)**.*"

**R2.8:** P.4 *However, as Uribe et al. (2019) say,* — weird phrasing.

**Response:** thanks very much for pointing this out\! We agree that the phrasing was colloquial. We have replaced the verb "say" with "note" to adhere to academic standards. The revised text in the Background section reads:

"*For example, the meta-analysis of Lamm et al. (2011) indicated that during the emotional empathy tasks, bilateral anterior insula and medial/anterior cingulate were consistently activated across analysed functional Magnetic Resonance Imaging (fMRI) studies. **However, as Uribe et al. (2019) note**, only a handful of studies exist that examined the neuroanatomical basis of empathy as a trait."* 

**R2.9:** *scales tend to measure rather self-control, imagination (Batchelder et al., 2017\) and neuroticism (Spreng et al., 2009).* — Strong Claim

**Response:** thanks very much for pointing this out\! We agree that the original wording was too definitive. We have softened the statement to reflect that these subscales have been *associated with* or *may capture* these constructs, rather than asserting they measure them primarily or exclusively. We have modified the text in the Background section (and clarified the corresponding justification in the Measures section).

Background:   
*Although this self-report measure is the most widely used assessment tool for measuring empathy (Chrysikou & Thompson, 2016; Hall & Schwartz, 2019), some of its subscales **have been criticized for potentially capturing** self-control, imagination (Batchelder et al., 2017\) and neuroticism (Spreng et al., 2009).*

Methods \- Measures section:  
*"**We chose the TEQ because alternative scales, such as the IRI, have been criticized for potentially capturing** related constructs such as self-control, imagination (Batchelder et al., 2017), and neuroticism (Spreng et al., 2009)."*

**R2.10:** *"These partial volume effects occur when the VBM erroneously perceives geographically close but functionally and anatomically distant areas as the same, hindering accurate assessment of cortical surface features (Bachmann et al., 2023)."* — This is excellent \- you should summarize this succintly as the methods problem in the abstract (that is currently vague).

**Response:** thanks very much for this encouraging comment\! We agree that specifying the methodological limitation in the Abstract improves clarity significantly. We have replaced the general statement about "methodological limitations" with a specific reference to partial volume effects, as detailed in the Background section of the abstract.

***"Background:** The link between neuroanatomy and empathy was a primary aim of many studies in the past. However, these studies **are often limited by partial volume effects inherent to Voxel-Based Morphometry (VBM), which hinder the accurate assessment of cortical features.** To overcome these limitations, we used Surface-Based Morphometry (SBM) to investigate the relationship between sulcal depth and empathy for the first time."*

**R2.11:** P.5 *"Surface Based Morphometry (SBM)"* — Reference?

**Response:** thanks very much for this attention to detail\! We have added the appropriate reference for Surface-Based Morphometry (SBM) to the Background section. We cited Dahnke et al. (2013), as this paper describes the specific projection-based thickness method used in our study (CAT12).

*"These methodological problems of the VBM can be bridged by techniques developed more recently such as Surface Based Morphometry \- SBM \- **(Dahnke et al., 2013\)**."*

**R2.12:** "the Partial volume..." — "the" is awkward and Partial shouldn't be capitalized.

**Response:** thanks very much for this correction\! We have corrected the grammar and capitalization as suggested. The sentence in the Background section now states:

*"In contrast to VBM, **SBM** is not prone to **partial volume effects** and allows the extraction of more detailed information about a cortical structure, such as gyrification, depth of sulci, or cortical thickness."*

**R2.13:** *"First, the authors did not explore if the brain regions, previously linked to empathy in fMRI studies, are actually associated with empathy when examined using the SBM technique."* — Unclear

**Response:** thanks very much for pointing this out\! We agree that the phrasing was ambiguous regarding which "authors" were being referred to (us or the previous researchers), and the sentence structure was unclear. We have rephrased the sentence to clearly state that previous SBM studies did not examine the specific regions typically identified in functional imaging. The revised text in the Background section looks as follows:

*"First, **these studies did not investigate whether the brain regions consistently activated in fMRI studies of empathy display structural associations with trait empathy when examined using SBM.**"*

**R2.14:** "the previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011\) suggested that the neural activity" — minor, but "the " is not needed before "previous functional"... or "neural activity."

**Response:** thanks very much for this correction\! We have removed the unnecessary articles to improve the flow of the text. The sentence in the Background section now states:

*"More specifically, **previous functional neuroimaging studies** (Fan et al., 2011; Lamm et al., 2011\) suggested that **neural activity** in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy."*

**R2.15:** *"that the neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy."* — many more regions are associated with state empathy, including IPL, STS, DLPFC, OFC, IFG, to name a few.

**Response:** thanks very much for pointing this out\! We agree that the neural network supporting empathy involves a broader set of regions than just the insula and ACC. We have updated the text to acknowledge these additional areas to provide a more comprehensive overview of the literature in the Background section: 

*"More specifically, previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011\) suggested that neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy, **alongside other key regions such as the Inferior Parietal Lobule (IPL), Superior Temporal Sulcus (STS), Dorsolateral Prefrontal Cortex (DLPFC), Orbitofrontal Cortex (OFC), and Inferior Frontal Gyrus (IFG)**."*

**R2.16:** *"Currently, there is no study that would explore associations between empathy and either gyrification or sulcus depth of cortical regions."* — weird phrasing: would say "that explores associations"

**Response:** thanks very much for this suggestion\! We have corrected the phrasing to be more direct. The sentence in the Background section now reads:

*"Currently, there is no study **that explores** associations between empathy and either gyrification or sulcus depth of cortical regions."*

**R2.17:** P.6 "whether the degree of trait emotional empathy could not be more accurately predicted using gyrification and sulcus depth rather than cortical thickness." — that sounds like 4 hypotheses. Please rephrase accordingly.

**Response:** thanks very much for this insightful comment\! We acknowledge that the original phrasing was complex and could be interpreted as multiple nested hypotheses. We have simplified this sentence to clearly state our exploratory aim: to compare the predictive performance of these distinct cortical features. The revised text in the Background section looks as follows:

*"Thus, to fill this knowledge gap, our study had two aims. First, to verify the research hypothesis: cortical thickness in the left insula (Hypothesis 1), right insula (Hypothesis 2\) and left ACC (Hypothesis 3\) is positively associated with the trait emotional empathy. Second, **to compare the predictive accuracy of gyrification, sulcal depth, and cortical thickness for trait emotional empathy.**"*

**R2.18:** P.7 "quality assessment results indicated that no respondent would fill in the questionnaire in an extremely short time. Outlier screening indicated that 1 respondent answered almost all questions/items in the online survey in the same way." — minor revision for grammar: "QA results indicated that no respondents filled in the questionnaire in an excessively short time." (how was this defined?)

**Response:** thanks very much for this correction and for prompting us to be more precise\! We have corrected the grammar and explicitly defined the threshold used for the quality assessment. Based on our exclusion criteria script, "excessively short time" was defined as a duration of less than 3 minutes. We have updated the Methods section (Participants subsection) as follows:

*"Consequently, these few respondents were removed from a dataset listwise. Quality assessment results indicated that no **respondents filled** in the questionnaire in an excessively short time **(defined as duration \< 3 minutes)**. Outlier screening indicated that 1 respondent answered almost all questions/items in the online survey in the same way."*

**R2.19:** P.8 *"focus on its emotional aspect"* — focus "on"

**Response:** thanks very much for this correction\! We have fixed the preposition. The text in the Measures section now states:

*"To assess the degree of empathy, the study used the Toronto Empathy Questionnaire (TEQ). This scale is recognised as a valid and reliable tool for assessing trait empathy with a **focus on** its emotional aspect (Spreng et al., 2009)."*

**R2.20:** P.9 *"a 15 mm Gaussian kernel, and the gyrification index and sulcal depth were smoothed with a 20 mm kernel Full Width at Half Maximum (FWHM"* — Please reference where these parameters are taken from.

**Response:** thanks very much for this important question\! We selected these smoothing kernels based on the default recommendations in the CAT12 manual and previous methodological work to ensure an optimal signal-to-noise ratio for surface-based features. We have added the corresponding references (Gaser & Dahnke, 2016; Luders et al., 2006\) to the Methods section.

*"The cortical thickness images underwent smoothing with a 15 mm Gaussian kernel, and the gyrification index and sulcal depth were smoothed with a 20 mm kernel Full Width at Half Maximum \- FWHM \- **(Gaser & Dahnke, 2016; Luders et al., 2006\)**."*

**R2.21:** P.10 *"sampled and smoothed GI maps for the whole-cortex surface-based morphometry (SBM) analyses of gyri cation described later in the Statistical Analysis"* — strange formatting

**Response:** thanks very much for spotting this\! We apologize for the editing error. It appears to be a copy-paste duplication that occurred during the drafting process, resulting in broken words and repeated paragraphs. We have removed the duplicated text and corrected the formatting. The revised sentence in the Methods section as this:

*"We used these resampled and smoothed GI maps for the whole-cortex Surface-Based Morphometry (SBM) analyses of gyrification described later in the Statistical Analysis section."*

**R2.22:** *"visual inspection of the histogram suggested that TEQ data were not highly skewed or kurtotic."* — A Q-Q plot or measures of kurtosis/skew would help this argument. otherwise why do any tests at all?

**Response:** thanks very much for this helpful suggestion\! We agree that relying solely on a histogram can be subjective. We have expanded our assessment to include a visual inspection of the Q-Q plot, which confirmed that the data deviations were not severe enough to preclude parametric testing. We have updated the Statistical analysis section to reflect this more robust check.

*"Although the Shapiro-Wilk test indicated that TEQ scores are not normally distributed (W \= 0.96, p \= 0.030), visual inspection of the **histogram and Q-Q plot** suggested that TEQ data were not highly skewed or kurtotic. For this reason, we used parametric methods to test the hypotheses of this study."*

**R2.23:** *"For this reason, we used parametric methods to test the hypotheses of this study"* — Would be interesting to see how it goes with non-parametric.

**Response:** thanks very much for this interesting suggestion\! We agree that given the slight deviation from normality, a robustness check is valuable. We performed a sensitivity analysis using non-parametric Spearman correlations for the relationship between the ROI cortical thickness measures and empathy. The results were consistent with the parametric findings, confirming the negative associations. We have added a statement regarding this verification to the Results section.

*"Linear mixed effect models showed that contrary to our Hypothesis (H1), there was a significant negative association between the cortical thickness of the left insula and empathy score: B \= \-4.72; 95% CI \[-8.52, \-0.92\]; SE \= 1.96; p \= 0.019. In contrast with our second hypothesis (H2), there was no significant association between right insula and cortical thickness: B \= \-0.64; 95% CI \[-4.97, 3.70\]; SE \= 2.17; p \= 0.770. Finally, contrary to our third hypothesis (H3), there was a significant negative association between cortical thickness in the left ACC and empathy: B \= \-5.47; 95% CI \[-9.48, \-1.46\]; SE \= 2; p \= 0.008. **We also verified these results using non-parametric Spearman correlations, which confirmed the direction and significance of the reported associations (see correlation table in appendix).** The neural localization of these areas is depicted in Figure 1 below."*

**R2.24:** *"same dependent variable (TEQ score) but with differing independent variables. These independent variables were cortical thickness in 1\) left insula, 2\) right insula, and left A"* — any correction for multiple comparisons?

**Response:** thanks very much for this question\! As detailed in our response to comment R2.4, we did not apply a strict correction for multiple comparisons (e.g., Bonferroni) to the ROI analyses because these were specific, *a priori* hypotheses derived from previous meta-analytic findings (Fan et al., 2011), rather than an exploratory search across the whole brain. We have added a clear justification for this approach in the Statistical analysis section.

*"Next, we compared sociodemographic groups in their empathy level. Due to the heterogeneity of variances across certain sociodemographic groups, we used robust versions of parametric tests for group comparisons. **Regarding the issue of multiple comparisons, we adopted a two-fold approach. For the ROI analysis, correction was not applied as these tests represented a limited number of specific, a priori hypotheses derived from previous meta-analyses (Fan et al., 2011). For the prediction of empathy from high-dimensional cortical features (whole-brain analysis), we employed a multivariate machine learning framework (SPLSR).**"*

**R2.25:** P.11 "For this reason, after having tested the hypotheses using a linear model, we also fitted non-linear mixed effect models containing 1\) quadratic, 2\) cubic, and 3\) quartic terms. Consequently, these models were compared using the Bayesian Information Criterion (BIC) to select the best-fitting model." — great\!\!

**Response:** thanks very much for this positive feedback\! We are glad that you appreciate our approach to testing non-linear relationships, as we believe this provides a more nuanced understanding of the structural correlates of empathy.

**R2.26:** P.12 *"In the SPLSR, the Least Absolute Shrinkage and Selection Operator (LASSO) is used to penalize loading vectors to latent variables during their construction so that only important features can be selected (Lê Cao et al., 2008). Taken together, the key difference between PLSR and SPLSR is that the SPLSR uses only the most important features while omitting those that are less influential (Lê Cao et al., 2008"* — I'm concerned you didn't use a training, etc. or a leave-n-out method to refine the penalty parameters. How were these chosen?

Response: thanks very kindly for this critical question\! We apologize for not being sufficiently explicit about the tuning process in the previous draft. We indeed used a rigorous tuning procedure to select the penalty parameters (specifically the keepX parameter, which determines the sparsity/number of selected variables). As described in the mixOmics framework, we employed Leave-One-Out Cross-Validation (LOOCV) specifically to tune this parameter. We tested a grid of potential keepX values (ranging from 5 to the total number of features) and selected the value that maximized the predictive performance (R2) on the left-out samples. We have updated the Methods section to explicitly describe this tuning process.

"*Prior to fitting SPLSR models, morphometric data were standardised, variables with zero or near zero variance were removed, and variables were scaled. To select the appropriate number of components in SPLSR, we first tried to fit SPLSR models with a varying number of components. Next, we used the BIC to identify the optimal number of components for our SPLSR models. As the number of features in our SPLSR models was relatively large (around 600), selecting only the most relevant features was necessary.* ***The sparsity parameter (keepX), determining the number of features to retain, was tuned using LOOCV. We tested a range of potential keepX values. For each value, the model was trained on N-1 subjects and validated on the remaining subject. The optimal keepX was identified as the value that maximized the cross-validated R2 (Q2). Once the optimal number of features was determined, the final SPLSR model was fitted to the entire dataset using this specific sparsity parameter. The features retained (i.e., those with non-zero coefficients) in this final model constituted the selected feature set used for interpretation. We used LOO cross-validation not only for feature selection but also for assessing each model’s effectiveness on data on which it had not been trained***. After the optimal number of features in each of the cortical measures was found, we built three separate SPLSR models (one for thickness, one for depth, and one for gyrification)."

**R2.27:** P.14 *"Socio-demographic testing indicated that most participants had a university education, were not married, were female, and were religious. The Wilcoxon test indicated that there was a significant difference between males and females in empathy scores. Further details can be found in Table 1."* — Add numbers or reference table\! And the parameter estimates for the significant difference. Was sex incorporated as a confound?

**Response:** thanks very much for this insightful comment\! We have updated the Results section to include the specific test statistics for the gender comparison directly in the table. We also explicitly confirmed in the text that gender was included as a covariate in all subsequent analyses to control for this difference.

"*Socio-demographic testing indicated that most participants had a university education, were not married, were female, and were religious. The Wilcoxon test indicated that there was a significant difference between males and females in empathy scores. **Gender was subsequently included as a covariate in all regression models to control for this potential confound.** Further details can be found in Table 1\.*"

**R2.28:** p.16 *"In contrast with our second hypothesis (H2), there was no significant association between right insula and cortical thickness: B \= \-0.64; 95% CI \[-4.97, 3.70\]; SE \= 2.17; p \= 0.770. F"* — this is miswritten yes?

**Response:** thanks very much for spotting this error\! You are absolutely correct; the sentence was miswritten. It was intended to describe the association between cortical thickness in the right insula and *empathy*, rather than between the insula and cortical thickness. We have corrected the sentence to clearly state that there was no significant association between cortical thickness in the right insula and empathy.

*"In contrast with our second hypothesis, there was no significant association **between cortical thickness in the right insula and empathy**: B \= \-0.64; 95% CI \[-4.97, 3.70\]; SE \= 2.17; p \= 0.770.*"

**R2.29:** "left ACC" — should clarify dorsal ACC. Left insula looks more like IFG.

**Response:** thanks very kindly for this anatomical refinement\! We have updated the terminology to specifically refer to the dorsal Anterior Cingulate Cortex (dACC) throughout the manuscript to maximize precision. Regarding the left insula, while the coordinates were derived from the insula cluster in the referenced meta-analysis, we have added a note acknowledging its close anatomical proximity to the Inferior Frontal Gyrus (IFG), which is relevant for interpretation.

Methods \- Surface-Based Morphometry and ROI Analysis part:  
*"The Regions of Interest (ROI) analysis focused on the two structures: bilateral insula (left: x \= \-42, y \= 18, z \= 0; right: x \= 38, y \= 24, z \= \-2) and the **left dorsal Anterior Cingulate Cortex (dACC)** (x \= \-2, y \= 24, z \= 38). Coordinates of these two MNI locations were acquired from the meta-analysis of Fan et al. (2011), which showed that neural activity in these two structures was positively associated with state empathy. We used Schafer et al.’s (2018) cortical atlas with 600 parcellations to estimate mean cortical thickness, gyrification, and sulcal depth values in individual brain areas. In the next step, we mapped MNI coordinates on the Schafer et al. (2018) atlas template to obtain the label of neural areas from the Schafer atlas for ROI analysis. **We also acknowledge that the left insula coordinate is located in close proximity to the Inferior Frontal Gyrus (IFG)."***

Abstract:   
***"Methods** Our study sample consisted of 62 adults. Trait empathy was measured by the Toronto Empathy Questionnaire. We used methods from machine learning (e.g., Leve-one-out cross-validation – LOOCV – in conjunction with Sparse Partially Least Squares regression \- SPLSR) to evaluate what cortical feature (gyrification, sulcal depth, and cortical thickness) will most accurately predict the degree of trait emotional empathy. We tested the hypotheses of the present study using Linear Mixed Effects models. The Regions of Interest (ROI) tested within these hypotheses included bilateral insula and dorsal Anterior Cingulate Cortex (dACC).* 

***Results** A significant negative association was found between the cortical thickness of the left insula and trait empathy score (B \= \-4.72; 95% CI \[-8.52, \-0.92\]; p \= 0.019). In addition, there was a negative association between cortical thickness in the **left dACC** and empathy (B \= \-5.47; 95% CI \[-9.48, \-1.46\]; p \= 0.008)."*

**R2.30:** p.19 *approximately 74% of participants' scores in the TEQ,* — this seems misphrased.

**Response:** thanks very much for this correction\! We agree that the phrasing was statistically imprecise. We have corrected the text to accurately reflect that the model explained a proportion of the *variance* in the scores, rather than predicting a percentage of the participants.

*In more detail, **on the training data**, the model **explained approximately 75% of the variance in empathy scores** using sulcal depth and gyrification index. Other cortical measures, such as thickness, predicted empathy scores to a lower degree.*

**R2.31:** P.21 *"all regions were positively related to empathy (Figure 4). Component loadings across the three cortical measures are reported in Supplementary Material 2"* — Is thickness generally orthogonal to these depth and gyrus-based measures? How are you comparing efficacy across approaches?

**Response:** thanks very much for this insightful comment\! regarding the relationship between measures, we agree that cortical thickness, sulcal depth, and gyrification are biologically related and not strictly orthogonal. However, our aim was to determine which distinct morphological feature set holds the greatest predictive power for trait empathy. To compare efficacy across approaches, we trained separate SPLSR models for each feature type and compared their predictive performance using strict LOOCV metrics, specifically the cross-validated R2 (often denoted as Q2) and the RMSEP. We have added text to the Methods section to explicitly define this comparative strategy.

*"After the optimal number of features in each of the cortical measures was found, we built **three separate SPLSR models (one for thickness, one for depth, and one for gyrification). To compare the efficacy across these approaches, we evaluated the models based on their generalization performance on unseen data, specifically comparing their Cross-Validated R2 (Q2) and Root Mean Square Error of Prediction (RMSEP)."***

**R2.32:** P.22 *"derived from functional studies"* — The process of derivation should be desceibed in more detail.

**Response:** thanks very much for this helpful guidance\! We agree that the theoretical link between functional activation and our structural hypotheses needs to be explicit. We have inserted a detailed explanation into the **Statistical analysis** section, clarifying that our models were designed to test whether structural features in established functional empathy nodes (insula, dACC) predict trait empathy.

"*Finally, our analysis focused on hypothesis testing. **These hypotheses were predicated on the assumption that the structural integrity of brain regions consistently recruited during functional state empathy tasks—specifically the bilateral insula and dACC (Fan et al., 2011; Lamm et al., 2011)—would predict individual differences in trait emotional empathy*****.**"

**R2.33:** *We found a negative association between the cortical thickness of the left insula, ACC, and empathy.* — I thought it was positive\!

**Response:** thanks very much for this comment\! You are absolutely right to note the discrepancy; our initial hypothesis (derived from functional literature) indeed predicted a **positive** relationship. However, our structural data revealed a significant **negative** association. We have double-checked the directionality of our coefficients (B \= \-4.72 and B \= \-5.47), and they consistently indicate that higher trait empathy is associated with *thinner* cortex in these regions in our sample. To ensure this is unambiguous for the reader, we have added a clarifying parenthetical statement to the Results section.

*"Linear mixed effect models showed that contrary to our Hypothesis (H1), there was a significant negative association **(i.e., thinner cortex)** between the cortical thickness of the left insula and empathy score: B \= \-4.72; 95% CI \[-8.52, \-0.92\]; SE \= 1.96; p \= 0.019."*

**R2.34:** *"could be explained by the fact that the study of Massey et al. focused on the cognitive aspect of empathy, while the present study was interested in emotional empath"* — This should be front and center in abstract, intro, etc. As it is a major confound otherwise. This is not an "empathy" predicting study per se.

**Response:** thanks very much for this critical observation\! We fully agree that precision regarding the construct is essential to avoid confounds and misleading comparisons. We have revised the Title, Abstract, and Introduction to consistently use the specific term **"**trait emotional empathy**"** instead of the generic "empathy." This ensures the reader understands the specific scope of our study immediately.

Title:   
*"Predicting the degree of **trait emotional empathy** from the cortical features..."*

Abstract (Background):   
*To overcome these limitations, we used Surface-Based Morphometry (SBM) to investigate the relationship between sulcal depth and **trait emotional empathy** for the first time.*

Abstract (Conclusions):  
***In the context of the machine learning analysis,** sulcal depth is superior to cortical thickness in predicting the degree of **trait emotional empathy**.*

Background:  
*"The second limitation is that these two studies only explored the relationship between empathy and cortical thickness but omitted other cortical features that might be important for the explanation of individual differences in empathy and for empathy prediction. Currently, there is no study **that explores** associations between **trait emotional empathy** and either gyrification or sulcus depth of cortical regions."*

**R2.35:** P.23 *"ne possible explanation could be that the present study focused on empathy as a trait, whereas functional studies focused on empathy as a state (Lang et al., 2011; Masten et al., 2011)."* — Well you used ROI's associatd with state empathy....so you had an unspoken hypithesis that state and trait empathy would be cross related.

**Response:** thanks very much for this sharp observation\! We fully agree. Our selection of ROIs was indeed driven by the assumption that the neural networks underlying state empathy would also underpin trait empathy. We have revised the Discussion to explicitly acknowledge this premise. We clarify that while we found the expected *overlap* in the involved regions (confirming the cross-relation), the *directionality* of the structural relationship (negative) differed from the functional relationship (positive), suggesting a complex structure-function link rather than a lack of relation.

*"Importantly, it remains to be explained why our results do not correspond with our hypotheses (H1 and H3), as well as the results from functional studies, which found a positive link between neural activity in the left insula, **dACC**, and empathy. **While our ROI selection was predicated on the hypothesis that state and trait empathy share a common neural basis, our results suggest that the nature of this association differs between modalities.** One possible explanation could be that the present study focused on empathy as a trait, whereas functional studies focused on empathy as a state (Lang et al., 2011; Masten et al., 2011). **Specifically, efficient neural processing in these shared regions—manifesting as high activation during state empathy—might be structurally supported by cortical pruning (thinner cortex) in trait empathy.** This explanation can also be supported by the results of Banissy et al. (2012), who examined empathy as a trait and also found a negative relationship between empathy and grey matter density in the left insula and **dACC**."*

**R2.36:** *"Eres et al. (2015) found a slight correlation between right insula and empathy (r=0.23) using 176 participants with a pvalue being close to the significance threshold (p-value=0.021). Thus, it is possible that neither our study (n=62) nor Banissy et al. (2012), with 118 participants, were able to detect such a small effect which was on a border of significance threshold as compared with high powered study of Eres et al. (2015)."* — you would want to compare effect sizes. also clarify cognitive/affective, state trait empathy as you frequently just use "empathy" thorughout.

**Response:** thanks very much for this valuable suggestion\! We agree that discussing effect sizes provides a more robust explanation for the null findings than p-values alone. We have revised the Discussion to explicitly reference the small effect size reported by Eres et al. (2015) and the consequent power limitations of smaller studies. Furthermore, we have carefully reviewed this section to ensure that "empathy" is consistently qualified as **trait emotional empathy** to avoid ambiguity and distinguish it from cognitive or state empathy.

*"In contrast with our hypothesis (H2), we did not observe a significant relationship between the cortical thickness in the right insula and **trait emotional empathy**. This contradicts the results of the study of Eres et al. (2015) but is in line with the findings of Banissy et al. (2012). A reason for this discrepancy could be statistical power. In more detail, Eres et al. (2015) found a **small correlation** between right insula and **trait emotional empathy** (r=0.23) using 176 participants. Thus, it is possible that neither our study (n=62) nor Banissy et al. (2012), with 118 participants, **possessed sufficient statistical power to detect such a small effect**, as compared with the high powered study of Eres et al. (2015). This explanation aligns with the results of the SBM study of Schmidt et al. (2017), which also did not find an association between the right insula and **trait emotional empathy** using 20 subjects. Another explanation is that in the study of Eres et al. (2015), the center of grey matter density was anatomically located on the border between the right insula and Inferior Frontal Gyrus (IFG). Thus, it is possible that in the study of Eres et al. (2015), the primary source of an effect comes from the IFG rather than from the right insula. This explanation seems to be supported by the studies causally linking the IFG with **emotional empathy** (Y. Li et al., 2021)."*

**R2.37:** P.24 *"with empathy score."* — awkward writing.

**Response:** thanks very much for this stylistic improvement\! We agree that the phrasing was awkward. We have rephrased the sentence to be more fluid and precise, replacing "empathy score" with the specific construct being measured. After this modification, the text in the Discussion section looks as follows:

"*In our study, we also discovered that sulcus depth in the Superior Temporal Gyrus (STG) **was the strongest predictor of trait emotional empathy.***"

**R2.38:** P.25 *According to our results, sulcus depth is a more accurate predictor of empathy than cortical thickness.* — again, I don't see this in the study.

**Response:** thanks very much for this critical comment\! We apologize if this finding was not highlighted clearly enough in the results. This conclusion is based on the direct comparison of the predictive performance metrics (Q2 and RMSEP) from the separate SPLSR models trained on each feature type. Our analysis showed that the model trained on sulcal depth explained significantly more variance in trait emotional empathy on unseen data compared to the model trained on cortical thickness. We have revised the Discussion to explicitly contextualize this finding within the machine learning framework.

*According to our **machine learning results**, sulcus depth **demonstrated superior predictive accuracy for trait emotional empathy compared to** cortical thickness, **as evidenced by a higher cross-validated R2 (Q2) and lower prediction error (RMSEP).** This finding cannot be directly compared with the results of previous studies since the present study is the first to compare predictive accuracy between cortical thickness and sulcus depth.*

**R2.39:** P.27 "neuroimaging techniques such as SBM" — technically an analysis technique

**Response:** thanks very much for this precise distinction\! We agree that SBM is an analysis method applied to neuroimaging data rather than an imaging technique itself. We have corrected the terminology in the Strengths and Limitations section.

*"First, advanced **neuroimaging analysis techniques** such as SBM were used to explore less studied structural correlates of trait emotional empathy, like sulcus depth. This has allowed us to uncover relationships that have been overlooked in previous research."*

**R2.40:** *"Potential practical applications of our findings are mainly prognostic. After the model we trained is improved based on additional data, psychologists might use this model as a supplementary tool for empathy assessment. This might be especially useful in individuals who have difficulties expressing their emotions verba"* — There is evidence that cross-cohort approaches may be necessary for actual prognostic application.

**Response:** thanks very much for this important caveat\! We fully agree that for a model to be clinically useful, it must demonstrate robustness across different populations and acquisition protocols. We have revised the Implications for practice section to explicitly acknowledge that our current results are a proof-of-concept and that future work must employ cross-cohort validation to ensure generalizability before any prognostic application.

*"Potential practical applications of our findings are mainly prognostic. **However, we acknowledge that moving from the current findings to clinical application will require validation using cross-cohort approaches to ensure the model generalizes across different populations and scanners.** After the model we trained is improved **and validated** based on additional data, psychologists might use this model as a supplementary tool for empathy assessment. This might be especially useful in individuals who have difficulties expressing their emotions verbally, i.e., in individuals with a high degree of alexithymia."*

**R2.41:** P.28 *"There are three main implications for future research. First, our findings suggest a need for a paradigm shift in empathy research, moving beyond conventional linear models to explore more complex, nuanced relationships between brain structure and function."* — First time this is brouight up. And hardly the first usage of nonlinear or multivariate tecniques, which are, in fact, in vogue. .

**Response:** thanks very much for this valid criticism\! We agree that the term "paradigm shift" was overstated, especially given the increasing adoption of multivariate techniques in the broader neuroimaging community. We have moderated this statement to emphasize the *utility* of applying these existing advanced methods specifically to the structural study of empathy, rather than claiming a novel revolution.

*"There are three main implications for future research. First, our findings **highlight the utility of applying non-linear and multivariate models—techniques increasingly used in broader neuroscience—to the specific study of empathy. Adopting these approaches allows researchers** to explore more complex, nuanced relationships between brain structure and function."*  
---

**Reviewer 3**

**R3.1:** "Overall, the manuscript provides a clear and coherent analysis of the structural correlates of trait emotional empathy."

**Response:** thanks very much for this encouraging feedback\! We are delighted that you found our manuscript to be clear and coherent. We appreciate the time you took to review our work and are glad that the focus on trait emotional empathy was communicated effectively.

**R3.2:** Introduction: The manuscript should better explain why findings from state-empathy fMRI studies are used to formulate hypotheses about trait empathy measured with a self-report scale.

**Response:** thanks very much for this helpful comment\! We agree that the theoretical bridge between functional state empathy and structural trait empathy was implicit. We have added a paragraph to the Introduction to explicitly justify this rationale. We posit that the neural architecture supporting the momentary experience of empathy (state) serves as the foundation for the stable disposition to experience it (trait), thereby justifying the use of functional ROIs for our structural hypotheses.

*"Thus, to fill this knowledge gap, our study had two aims. First, to verify research hypotheses **grounded in the assumption that the neural mechanisms underlying the momentary experience of empathy (state) are intrinsically linked to the stable disposition to experience empathy (trait). Specifically, we posited that the structural properties of brain regions consistently recruited during state empathy tasks—specifically the bilateral insula and dACC—would predict individual differences in trait emotional empathy.** Consequently, we hypothesized that cortical thickness in the left insula (Hypothesis 1), right insula (Hypothesis 2\) and left **dACC** (Hypothesis 3\) is positively associated with the trait emotional empathy."*

**R3.3:** Introduction: The critique of VBM is relevant but presented at excessive length. The introduction would benefit from a more concise discussion that focuses specifically on the limitations of VBM that directly justify the adoption of SBM in the current study.

**Response:** thanks very much for this constructive suggestion\! We agree that the critique of VBM was disproportionately long. We have condensed this section to focus strictly on the key methodological limitations—specifically partial volume effects and the inability to capture subtle cortical features—that directly motivate the use of SBM in our study.

*"Along with the problematic measures of empathy, structural neuroimaging research on empathy has **often relied on Voxel-Based Morphometry (VBM). However, VBM is susceptible to partial volume effects, where geographically close but functionally distinct areas are conflated, hindering accurate cortical assessment (Bachmann et al., 2023). Furthermore, VBM lacks the sensitivity to discern subtle cortical features.** These methodological problems can be bridged by **Surface-Based Morphometry (SBM) (Dahnke et al., 2013), which offers a precise reconstruction of the cortical surface and allows for the extraction of specific features such as gyrification and sulcal depth.**"*

**R3.4:** Methods: The description of the SPLSR feature selection procedure is not very clear to me. Although the manuscript notes that LOOCV was used for selecting relevant features, it does not clearly explain how sparsity was determined, how features were retained or discarded in each cross-validation iteration, or how the final set of selected features was derived from the LOOCV process. It will be nicer if the authors could describe this procedure in more detail.

**Response:** thanks very much for this helpful request for clarification\! We agree that the specific mechanics of the feature selection need to be transparent. We have expanded the Methods section to explicitly describe the tuning process. We clarified that the sparsity parameter (keepX) was optimized by maximizing the cross-validated Q2 across the LOOCV iterations. The final feature set was determined by applying this optimal keepX value to the final model fitted on the entire dataset.

"*Prior to fitting SPLSR models, morphometric data were standardised, variables with zero or near zero variance were removed, and variables were scaled. To select the appropriate number of components in SPLSR, we first tried to fit SPLSR models with a varying number of components. Next, we used the BIC to identify the optimal number of components for our SPLSR models. As the number of features in our SPLSR models was relatively large (around 600), selecting only the most relevant features was necessary.* ***The sparsity parameter (keepX), determining the number of features to retain, was tuned using LOOCV. We tested a range of potential keepX values. For each value, the model was trained on N-1 subjects and validated on the remaining subject. The optimal keepX was identified as the value that maximized the cross-validated R2 (Q2). Once the optimal number of features was determined, the final SPLSR model was fitted to the entire dataset using this specific sparsity parameter. The features retained (i.e., those with non-zero coefficients) in this final model constituted the selected feature set used for interpretation. We used LOO cross-validation not only for feature selection but also for assessing each model’s effectiveness on data on which it had not been trained***. After the optimal number of features in each of the cortical measures was found, we built three separate SPLSR models (one for thickness, one for depth, and one for gyrification)."

**R3.5:** Results: The interpretation of the SPLSR results is not entirely accurate. The manuscript describes the model as “predicting 74% of participants”, which misrepresents what SPLSR performance metrics (such as R²) actually indicate. These values reflect the proportion of variance explained by the model, not the proportion ofindividuals whose scores can be predicted.

**Response:** thanks very much for this precise statistical correction\! We completely agree that the original phrasing was misleading regarding the interpretation of the R2 metric. We have corrected the text in the Results section to accurately state that the model explained a proportion of the *variance* in the scores, rather than predicting a specific percentage of participants.

"*Results: In more detail, the model **explained approximately 75% of the variance in empathy scores on the training data** using sulcal depth and gyrification index."*

**R3.6:** Results: The sulcal depth findings highlight the superior temporal gyrus as the strongest predictor, but the specific parcels (from the Schafer 600-parcel atlas) contributing to this effect are not reported.

**Response:** thanks very much for this attention to detail\! We agree that reporting the broad anatomical region is insufficient given the granularity of the atlas used. We have updated the **Results** section to explicitly name the specific Schafer-600 parcels that emerged as the strongest predictors in the model to ensure replicability and precision.

"*The stronger positive predictor of the empathy score was sulcus depth in the Superior Temporal Gyrus **(specifically the 17Networks\_LH\_TempPar\_3 parcel)**. The sulcal depth in the right temporo-occipital area **(Dorsal Attention Network, specifically parcel 17Networks\_RH\_DorsAttn\_Post\_3)** was the strongest negative predictor of empathy.*"

**R3.7:** Discussion: The interpretation of the negative association between empathy and cortical thickness in the left insula and ACC could benefit from a more cautious tone. While comparisons with previous studies are helpful, the manuscript may overstate the contrast between state- and trait-empathy findings without fully considering alternative explanations such as measurement differences or sample size limitations.

**Response:** thanks very much for this thoughtful recommendation\! We agree that while the state vs. trait distinction is a plausible framework, it should not be presented as the sole explanation for the findings. We have revised the Discussion to adopt a more cautious tone, explicitly acknowledging that methodological factors—such as heterogeneity in measurement tools and varying statistical power—likely contribute to the discrepancies observed in the literature.

*"One possible explanation could be that the present study focused on empathy as a trait, whereas functional studies focused on empathy as a state (Lang et al., 2011; Masten et al., 2011). Specifically, efficient neural processing in these shared regions—manifesting as high activation during state empathy—might be structurally supported by cortical pruning (thinner cortex) in trait empathy. **However, we interpret this distinction with caution. Methodological heterogeneity, such as the use of different measurement tools (e.g., TEQ vs. IRI) or variations in sample size and statistical power across studies, may also contribute to the observed discrepancies.**"*

**R3.8:** Discussion: The discussion of non-linear effects is interesting but somewhat speculative. It would be helpful for the authors to more clearly distinguish empirical findings from theoretical conjectures and to highlight the need for replication in larger samples.

**Response:** thanks very much for this constructive feedback\! We agree that our interpretation of the non-linear effects relies on analogies to other fields (e.g., BMI studies) rather than direct biological evidence from our sample. We have revised the **Discussion** to explicitly label these interpretations as speculative hypotheses. We have also added a strong caveat emphasizing that because this is the first study to report such non-linear associations with empathy, replication in larger, independent samples is essential.

*"Our analysis also suggested a non-linear relationship between cortical thickness in the left insula and **trait emotional empathy**. This finding is difficult to compare with previous studies since, to the best of our knowledge, no study examined the relationship between neural structure and empathy using non-linear methods. Although non-linear modeling is rarely used to study the relationship between brain structure and empathy, it is not novel in other fields of neuroscience. For instance, other studies, like those by (Bohon & Welch, 2021\) and (Corriveau-Lecavalier et al., 2020), have used similar methods to explore different brain-body relationships. For example, Bohon & Welch (2021) research showed that Body Mass Index (BMI) has a two-phase relationship with the size of the hippocampus: initially, a BMI increase is related to an increase of the grey matter volume in the hippocampus; however, beyond a certain point, further increases in BMI were actually related to decreased hippocampal volume. In a similar way, we can **hypothesize** that a certain level of thickness in the left insula is beneficial for empathy, but beyond that level, the relationship changes. **However, we emphasize that this interpretation implies a theoretical mechanism that goes beyond our current investigation. Given the exploratory nature of our non-linear analysis, these findings should be considered preliminary and require replication in larger, independent samples to determine their stability.**"*

**R3.9:** Discussion: The comparison with prior studies could be more balanced. Some discrepancies are attributed mainly to sample size, but other methodological differences (e.g., differing empathy measures, SBM vs.VBM methods) should also be acknowledged.

**Response:** thanks very much for this comprehensive suggestion\! We agree that attributing discrepancies solely to sample size is an oversimplification. We have expanded the discussion regarding the conflicting findings (particularly concerning the right insula) to explicitly acknowledge that differences in morphometric techniques (VBM vs. SBM) and assessment tools (IRI vs. TEQ) are likely contributing factors.

*"In contrast with our hypothesis (H2), we did not observe a significant relationship between the cortical thickness in the right insula and **trait emotional empathy**. This contradicts the results of the study of Eres et al. (2015) but is in line with the findings of Banissy et al. (2012). A reason for this discrepancy could be statistical power. In more detail, Eres et al. (2015) found a **small correlation** between right insula and **trait emotional empathy** (r=0.23) using 176 participants. Thus, it is possible that neither our study (n=62) nor Banissy et al. (2012), with 118 participants, **possessed sufficient statistical power to detect such a small effect**, as compared with the high powered study of Eres et al. (2015). **However, beyond statistical power, fundamental methodological differences likely play a significant role. For instance, Eres et al. (2015) utilized VBM, which is susceptible to partial volume effects, whereas our study employed SBM, yielding potentially different structural quantifications. Furthermore, variability in the empathy measures used across studies (e.g., IRI versus TEQ) may target slightly different facets of the construct, complicating direct comparison.** This explanation aligns with the results of the SBM study of Schmidt et al. (2017), which also did not find an association between the right insula and **trait emotional empathy** using 20 subjects.*"
