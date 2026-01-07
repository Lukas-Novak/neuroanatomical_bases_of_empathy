Dear Editor, dear Reviewers,

Thank you for forwarding the Reviewers’ comments and for the opportunity to revise our manuscript entitled “Predicting the degree of trait emotional empathy from cortical features using Surface-Based Morphometry”. In the following responses, we address each point made by the Editor and Reviewers with an indication of where it has led to a modification in the manuscript, including ‘Track changes’ in the revised manuscript. Modified or new text in the manuscript that was copied into the List of Changes is represented in **bold**.

**Editor’s comments:**

**E1.1:** In-house editorial comment: To aid our readers, and to maximise the accessibility of your manuscript, the title should have a clear, precise scientific meaning and should not contain a colon. Where possible, the title should be read as one concise sentence. Please could you re-write the title ensuring that it is informative and appropriate.

**Response:** We thank the Editor for this suggestion. We have rewritten the title to be more concise and informative: "Predicting the degree of trait emotional empathy from cortical features using Surface-Based Morphometry".

**Reviewer 1**

**R1.1:** "the topic is significant and innovative..."

**Response:** We appreciate the Reviewer’s recognition of the significance and innovative nature of our research topic.

**R1.2:** Sample Size Issue: The sample size of 62 participants is quite small for conducting machine learning analyses. This limited sample may lead to overfitting of the model, affecting the reliability and generalizability of the results. I recommend increasing the sample size to enhance the robustness of the model and the replicability of the findings.

**Response:** we fully share the Reviewer's concern regarding the sample size. While we understand that a larger sample size would be ideal, we were limited by the available data. Prompted by this comment, we performed a rigorous re-evaluation using nested cross-validation during the revision process. This analysis revealed that while models could fit the training data, they failed to generalize to unseen data (negative Q²), likely due to the high dimensionality relative to the sample size. We have explicitly acknowledged this limitation in the Discussion section and urged caution in interpreting the findings.

Discussion (Limitations):

"*Our study also has some limitations. First, we used cross-sectional data, prohibiting causal inferences. Second, **our sample size was modest relative to the number of features, which increases variance in model estimates and raises the risk of overfitting. SPLSR provided a sparse model representation, but the poor cross-validated performance indicates limited generalizability; therefore, regression coefficients should be treated as exploratory and interpreted with great caution. Overall, sample size remains one of the largest limitations of the present study, and our findings thus need to be interpreted with great caution**.*"

**R1.3:** ROI Selection Concerns: Among the three regions of interest (ROIs) selected, the anterior cingulate cortex (ACC) does not appear to be correctly positioned. According to relevant literature, this area seems to be closer to the mid-cingulate cortex (MCC). I suggest that the authors reassess the positioning of the ROIs to ensure alignment with current neuroanatomical standards.

**Response:** thanks very much for this insightful comment! We have reassessed the positioning of the ROIs. The coordinates were taken from Fan et al. (2011). We have clarified in the manuscript that while we used the term ACC based on the meta-analysis, the coordinates might fall into what is anatomically defined as MCC. We have updated the terminology where appropriate, for instance, in the Methods section:

"*The Regions of Interest (ROI) analysis focused on the two structures: bilateral insula (left: x = -42, y = 18, z = 0; right: x = 38, y = 24, z = -2) and the **left dorsal Anterior Cingulate Cortex (dACC)** (x = -2, y = 24, z = 38). **Coordinates of these two MNI locations were acquired from the meta-analysis of Fan et al. (2011), which showed that neural activity in these two structures was positively associated with state empathy. We acknowledge that, based on some parcellation schemes, the ACC coordinates may fall within the mid-cingulate cortex (MCC).** We used Schaefer et al.’s (2018) cortical atlas with 600 parcellations to estimate mean cortical thickness, gyrification, and sulcal depth values in individual brain areas.*"

**R1.4:** Inaccurate Terminology: The term "Neural Area" used in the manuscript is not precise. It would be more appropriate to refer to it as "Cortical Surface Area" to better reflect the content being discussed.

**Response:** thanks for noticing this! We have replaced the term "Neural Area" with "Cortical Surface Area" throughout the manuscript to better reflect the content.

**R1.5:** Errors in SPLSR Results: The results section of the SPLSR analysis mentions "Medial Wall" as a region, which does not correspond to actual brain tissue. Such terminology could mislead readers into thinking it is a valid brain region. I recommend the authors correct this and ensure that only actual brain tissue regions are discussed.

**Response:** thanks very much for pointing this out! We have corrected the results section to ensure that "Medial Wall" is not discussed as a valid brain region. We have also updated our analysis code to exclude this region from the SPLSR analysis.

---

**Reviewer 2**

**R2.1:** P.2 *“However, these studies suffer from methodological limitations that limit the interpretability of their results. To overcome these limitations, we used Surface-Based Morphometry (SBM) to investigate the relationship between sulcal depth and empathy for the first time. We also tested several hypotheses based on previous resea”* — Please be more specific as to how sulcal depth overcomes which limitations.

**Response:** thanks very kindly for this point! We have added a more specific explanation in the Background regarding how sulcal depth overcomes limitations of VBM and cortical thickness measures, specifically regarding partial volume effects and measurement errors. The modified text in the Background now looks as follows: 

"*In contrast to VBM, SBM is not prone to partial volume effects and allows the extraction of more detailed information about cortical structure, such as gyrification, sulcal depth, or cortical thickness. **Sulcal depth, in particular, provides a measure of cortical folding that is less susceptible to measurement errors than cortical thickness and may reflect early neurodevelopmental processes (Tung et al., 2025; van der Meer et al., 2021).** Despite these advantages of SBM, to the best of our knowledge, there are only two structural studies on trait emotional empathy (Bray et al., 2022; Schmidt et al., 2017) that used the SBM technique. However, these studies have two notable limitations. First, **these studies did not investigate whether the brain regions consistently activated in fMRI studies of empathy display structural associations with trait empathy when examined using SBM.** More specifically, previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011) suggested that neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy... However, the two SBM studies did not test research hypotheses concerning these regions.*"

**R2.2:** *"Leve-one-out"* — typo in abstract and awkward writing, not great.

**Response:** thank you very much for noting this! We have corrected the typo "Leve-one-out" to "Leave-one-out" in the Abstract.

**R2.3:** *"The SPLSR revealed that the empathy score could be predicted in 74% of study participants using just the sulcal depth of cortical areas."* — Is this the interpretation??? In 64% of participants prediction was above chance? This is unclear or innacurate.

**Response:** thanks very much for this point! We apologize for the confusion. We agree that the original phrasing was inaccurate. Prompted by the peer review process, we re-evaluated our models using a rigorous nested Leave-One-Out Cross-Validation (LOOCV) and realized that while the models showed moderate fit on the training data, they failed to generalize to unseen data (negative Q²). We have revised the Abstract and Results to transparently report this lack of out-of-sample prediction.

*"Abstract: The SPLSR models showed moderate training fit ($R^2$ ≈ 60% in gyrification) but **failed to generalize to unseen data, with negative cross-validated $Q^2$ values across all 3 cortical features.**"*

*"Results: Although in-sample fit appeared moderate for some models ..., out-of-sample performance under leave-one-out cross-validation was poor. **Cross-validated predictive performance was worse than a mean-only baseline, with negative $Q^2$ values for all models**..."*

**R2.4:** How did you correct for multiple comparisons?

Response: thanks very kindly for this important methodological question! We have clarified our approach regarding multiple comparisons in the Methods section. We distinguished between the hypothesis-driven part of the study (ROI analysis) and the data-driven part (machine learning). For the ROI analysis, we did not apply a strict correction (e.g., Bonferroni) because we tested a small number of specific, *a priori* hypotheses derived from previous meta-analytic evidence (Fan et al., 2011). For the exploratory whole-brain analysis, we utilized Sparse Partial Least Squares Regression (SPLSR). This multivariate technique circumvents the multiple comparisons problem typical of mass-univariate approaches by reducing data dimensionality into latent components and assessing the model's validity through Leave-One-Out Cross-Validation (LOOCV). We have added a paragraph explaining this rationale to the Statistical analysis section. 

*Next, we compared sociodemographic groups in their empathy level. Due to the heterogeneity of variances across certain sociodemographic groups, we used robust versions of parametric tests for group comparisons. **Regarding the issue of multiple comparisons, we adopted a two-fold approach. For the ROI analysis, correction was not applied as these tests represented a limited number of specific, a priori hypotheses derived from previous meta-analyses (Fan et al., 2011). For the prediction of empathy from high-dimensional cortical features (whole-brain analysis), we employed a multivariate machine learning framework (SPLSR). Unlike mass-univariate testing, which requires strict correction for the number of voxels/vertices tested, SPLSR handles high-dimensional data by modelling the covariance between predictors and the outcome, with model performance and feature selection validated via Leave-One-Out Cross-Validation (LOOCV) to prevent overfitting.** Finally, our analysis focused on hypothesis testing.*

**R2.5:** *"On new data, 23% of values in empathy score can be predicted using sulcal depth with a precision of approximately one point on the empathy scale."* — This is hard to interpret.

Response: thanks very much for pointing this out! We agree that the phrasing was ambiguous. In response to this comment, we have calculated the Root Mean Squared Error of Prediction (RMSEP) to provide a standard and interpretable measure of prediction error in the units of the outcome variable. This metric, derived from our revised nested cross-validation, confirms the limited generalization noted in our response to R2.3. We have revised the text to clearly state these performance metrics.

*"**Cross-validated predictive performance was worse than a mean-only baseline, with negative Q^2 values for all models (gyrification Q^2=-0.35; sulcal depth Q2=-0.14; cortical thickness Q2=-0.18). Consistent with this, prediction error (RMSEP) was 3.20 for sulcal depth, 3.48 for gyrification, and 3.25 for cortical thickness.***"

**R2.6:** P.3 *"Sulcal depth is superior to cortical thickness in predicting the degree of empathy."* — The way these are reported (thickness vs depth) is so different it is hard to compare them, yet the conclusion rests on their comparison.

**Response:** thanks very much for this insightful comment! We agree that comparing findings from the ROI analysis directly with the Machine Learning analysis differs in nature. In our machine learning analysis (revised during peer review), we compared the predictive performance of sulcal depth, gyrification, and cortical thickness using the same SPLSR framework. Our results showed that *all* features failed to generalize to unseen data (negative Q²). Consequently, we have removed the claim that sulcal depth is superior and instead concluded that morphometry alone did not support useful individual-level prediction in this sample.

Conclusions:
*"While ROI analyses revealed significant negative associations between cortical thickness and trait emotional empathy, **machine learning models failed to achieve reliable out-of-sample prediction, likely due to the high-dimensional feature space relative to sample size**."*

**R2.7:** *"The former reflects the “The tendency to vicariously experience other individuals’ emotional states” (Albiero et al., 2009)"* — this omits somatosensory and notor experience (e.g. Zaki et al., 2012)

**Response:** We have updated the definition of emotional empathy to include somatosensory and motor components. And after the modification, the text in the Background looks now as follows:

"*Empathy can be defined as “the drive or ability to attribute mental states to another person/animal, and entails an appropriate affective response in the observer to the other person’s mental state” (Baron-Cohen & Wheelwright, 2004). It is widely acknowledged that empathy consists of two components: a) emotional empathy and b) cognitive empathy. The latter “denotes the ability to take the mental perspective of others, allowing one to make inferences about their mental or emotional states” (Cox et al., 2012). The former reflects “the tendency to vicariously experience other individuals’ emotional states” (Albiero et al., 2009) **and involves somatosensory and motor representation of another's state (Zaki et al., 2012).***"

**R2.8:** P.4 *However, as Uribe et al. (2019) say,* — weird phrasing.

**Response:** thanks very much for pointing this out! We agree that the phrasing was colloquial. We have replaced the verb "say" with "note" to adhere to academic standards. The revised text in the Background section reads:

"*For example, the meta-analysis of Lamm et al. (2011) indicated that during emotional empathy tasks, bilateral anterior insula and medial/anterior cingulate were consistently activated across analysed functional Magnetic Resonance Imaging (fMRI) studies. **However, as Uribe et al. (2019) note**, only a handful of studies exist that examined the neuroanatomical basis of empathy as a trait."* 

**R2.9:** *scales tend to measure rather self-control, imagination (Batchelder et al., 2017) and neuroticism (Spreng et al., 2009).* — Strong Claim

**Response:** thanks very much for pointing this out! We agree that the original wording was too definitive. We have softened the statement to reflect that these subscales have been *associated with* or *may capture* these constructs. We have modified the text in the Background section and Measures section.

Background:   
*"Although this self-report measure is the most widely used assessment tool for measuring empathy (Chrysikou & Thompson, 2016; Hall & Schwartz, 2019), some of its subscales **have been criticized for potentially capturing** self-control, imagination (Batchelder et al., 2017), and neuroticism (Spreng et al., 2009)."*

Methods - Measures section:  
*"**We chose the TEQ because alternative scales, such as the IRI, have been criticized for potentially capturing related constructs such as** self-control, imagination (Batchelder et al., 2017), and neuroticism (Spreng et al., 2009)."*

**R2.10:** *"These partial volume effects occur when the VBM erroneously perceives geographically close but functionally and anatomically distant areas as the same, hindering accurate assessment of cortical surface features (Bachmann et al., 2023)."* — This is excellent - you should summarize this succintly as the methods problem in the abstract (that is currently vague).

**Response:** thanks very much for this encouraging comment! We agree that specifying the methodological limitation in the Abstract improves clarity. We have replaced the general statement about "methodological limitations" with a specific reference to partial volume effects. Text in the Abstract now reads:

***"Background:** The link between neuroanatomy and empathy was a primary aim of many studies in the past. However, these studies **are often limited by partial volume effects inherent to Voxel-Based Morphometry (VBM), which hinder the accurate assessment of cortical features.**"*

**R2.11:** P.5 *"Surface Based Morphometry (SBM)"* — Reference?

**Response:** thanks very much for this attention to detail! We have added the appropriate reference for Surface-Based Morphometry (SBM) to the Background section.

*"These methodological problems can be bridged by **Surface-Based Morphometry (SBM) (Dahnke et al., 2013)**, which offers a precise reconstruction of the cortical surface..."*

**R2.12:** "the Partial volume..." — "the" is awkward and Partial shouldn't be capitalized.

**Response:** thanks very much for this correction! We have corrected the grammar and case. The sentence in the Background section now states:

*"In contrast to VBM, **SBM** is not prone to **partial volume effects** and allows the extraction of more detailed information about cortical structure..."*

**R2.13:** *"First, the authors did not explore if the brain regions, previously linked to empathy in fMRI studies, are actually associated with empathy when examined using the SBM technique."* — Unclear

**Response:** thanks very much for pointing this out! We have rephrased the sentence to clearly state that previous SBM studies did not examine the regions identified in functional imaging. The revised text in the Background section looks as follows:

*"First, **these studies did not investigate whether the brain regions consistently activated in fMRI studies of empathy display structural associations with trait empathy when examined using SBM.**"*

**R2.14:** "the previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011) suggested that the neural activity" — minor, but "the " is not needed before "previous functional"... or "neural activity."

**Response:** thanks very much for this correction! We have removed the unnecessary articles. The sentence in the Background section now states:

*"More specifically, **previous functional neuroimaging studies** (Fan et al., 2011; Lamm et al., 2011) suggested that **neural activity** in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy..."*

**R2.15:** *"that the neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy."* — many more regions are associated with state empathy, including IPL, STS, DLPFC, OFC, IFG, to name a few.

**Response:** thanks very much for pointing this out\! We agree that the neural network supporting empathy involves a broader set of regions than just the insula and ACC. We have updated the text to acknowledge these additional areas to provide a more comprehensive overview of the literature in the Background section: 

*"More specifically, previous functional neuroimaging studies (Fan et al., 2011; Lamm et al., 2011) suggested that neural activity in the bilateral insula and the bilateral anterior cingulate cortex (ACC) is associated with state empathy, **alongside other key regions such as the Inferior Parietal Lobule (IPL), Superior Temporal Sulcus (STS), Dorsolateral Prefrontal Cortex (DLPFC), Orbitofrontal Cortex (OFC), and Inferior Frontal Gyrus (IFG)**."*

**R2.16:** *"Currently, there is no study that would explore associations between empathy and either gyrification or sulcus depth of cortical regions."* — weird phrasing: would say "that explores associations"

**Response:** thanks very much for this suggestion! We have corrected the phrasing to be more direct. The sentence in the Background section now reads:

*"Currently, there is no study **that explores** associations between trait emotional empathy and either gyrification or sulcus depth of cortical regions."*

**R2.17:** P.6 "whether the degree of trait emotional empathy could not be more accurately predicted using gyrification and sulcus depth rather than cortical thickness." — that sounds like 4 hypotheses. Please rephrase accordingly.

**Response:** thanks very much for this insightful comment! We have simplified this sentence to clearly state our exploratory aim. The revised text in the Background section looks as follows:

*"Thus, to fill this knowledge gap, our study had two aims. First, to verify research hypotheses... Second, **to explore the predictive accuracy of gyrification, sulcal depth, and cortical thickness for trait emotional empathy.**"*

**R2.18:** P.7 "quality assessment results indicated that no respondent would fill in the questionnaire in an extremely short time. Outlier screening indicated that 1 respondent answered almost all questions/items in the online survey in the same way." — minor revision for grammar: "QA results indicated that no respondents filled in the questionnaire in an excessively short time." (how was this defined?)

**Response:** thanks very much for this correction and for prompting us to be more precise! We have corrected the grammar and explicitly defined the threshold. We have updated the Methods section (Participants subsection) as follows:

*"Quality assessment results indicated that no **respondents completed** the questionnaire in an excessively short time **(defined as duration < 3 minutes)**. Outlier screening indicated that **1** respondent answered almost all questions/items in the online survey in the same way."*

**R2.19:** P.8 *"focus on its emotional aspect"* — focus "on"

**Response:** thanks very much for this correction! We have fixed the preposition. The text in the Measures section now states:

*"This scale is recognised as a valid and reliable tool for assessing trait empathy with a **focus on** its emotional aspect (Spreng et al., 2009)."*

**R2.20:** P.9 *"a 15 mm Gaussian kernel, and the gyrification index and sulcal depth were smoothed with a 20 mm kernel Full Width at Half Maximum (FWHM"* — Please reference where these parameters are taken from.

**Response:** thanks very much for this important question\! We selected these smoothing kernels based on the default recommendations in the CAT12 manual and previous methodological work to ensure an optimal signal-to-noise ratio for surface-based features. We have added the corresponding references (Gaser & Dahnke, 2016; Luders et al., 2006\) to the Methods section.

*"The cortical thickness images underwent smoothing with a 15 mm Gaussian kernel, and the gyrification index and sulcal depth were smoothed with a 20 mm kernel Full Width at Half Maximum - FWHM - **(Gaser & Dahnke, 2016; Luders et al., 2006)**."*

**R2.21:** P.10 *"sampled and smoothed GI maps for the whole-cortex surface-based morphometry (SBM) analyses of gyri cation described later in the Statistical Analysis"* — strange formatting

**Response:** thanks very much for spotting this\! We apologize for the editing error. It appears to be a copy-paste duplication that occurred during the drafting process, resulting in broken words and repeated paragraphs. We have removed the duplicated text and corrected the formatting. The revised sentence in the Methods section as this:

*"**We used these resampled and smoothed GI maps for the whole-cortex Surface-Based Morphometry (SBM) analyses of gyrification described later in the Statistical Analysis section.**"*

**R2.22:** *"visual inspection of the histogram suggested that TEQ data were not highly skewed or kurtotic."* — A Q-Q plot or measures of kurtosis/skew would help this argument. otherwise why do any tests at all?

**Response:** thanks very much for this helpful suggestion\! We agree that relying solely on a histogram can be subjective. We have expanded our assessment to include a visual inspection of the Q-Q plot, which confirmed that the data deviations were not severe enough to preclude parametric testing. We have updated the Statistical analysis section to reflect this more robust check.

*"Although the Shapiro-Wilk test indicated that TEQ scores are not normally distributed (W = 0.96, p = 0.030), visual inspection of the **histogram and Q-Q plot** suggested that TEQ data are not highly skewed or kurtotic. For this reason, we used parametric methods to test the hypotheses of this study."*

**R2.23:** *"For this reason, we used parametric methods to test the hypotheses of this study"* — Would be interesting to see how it goes with non-parametric.

**Response:** thanks very much for this interesting suggestion! We performed a sensitivity analysis using non-parametric Spearman correlations. The results were consistent with the parametric findings. We have added a statement regarding this verification to the Results section.

*"**We also verified these results using non-parametric Spearman correlations, which confirmed the direction and significance of the reported associations (see correlation table in Supplementary Material 2).**"*

**R2.24:** *"same dependent variable (TEQ score) but with differing independent variables. These independent variables were cortical thickness in 1) left insula, 2) right insula, and left A"* — any correction for multiple comparisons?

**Response:** thanks very much for this question\! As detailed in our response to comment R2.4, we did not apply a strict correction for multiple comparisons (e.g., Bonferroni) to the ROI analyses because these were specific, *a priori* hypotheses derived from previous meta-analytic findings (Fan et al., 2011), rather than an exploratory search across the whole brain. We have added a clear justification for this approach in the Statistical analysis section.

*"**Regarding the issue of multiple comparisons, we adopted a two-fold approach. For the ROI analysis, correction was not applied as these tests represented a limited number of specific, a priori hypotheses derived from previous meta-analyses (Fan et al., 2011). For the prediction of empathy from high-dimensional cortical features (whole-brain analysis), we employed a multivariate machine learning framework (SPLSR).**"*

**R2.25:** P.11 "For this reason, after having tested the hypotheses using a linear model, we also fitted non-linear mixed effect models containing 1) quadratic, 2) cubic, and 3) quartic terms. Consequently, these models were compared using the Bayesian Information Criterion (BIC) to select the best-fitting model." — great!!

**Response:** thanks very much for this positive feedback! We are glad that you appreciate our approach to testing non-linear relationships.

**R2.26:** P.12 *"In the SPLSR, the Least Absolute Shrinkage and Selection Operator (LASSO) is used to penalize loading vectors to latent variables during their construction so that only important features can be selected (Lê Cao et al., 2008). Taken together, the key difference between PLSR and SPLSR is that the SPLSR uses only the most important features while omitting those that are less influential (Lê Cao et al., 2008"* — I'm concerned you didn't use a training, etc. or a leave-n-out method to refine the penalty parameters. How were these chosen?

Response: thanks very kindly for this critical question! We apologize for not being sufficiently explicit about the tuning process in the previous draft. We significantly expanded the Methods section to describe our Nested Leave-One-Out Cross-Validation (Nested LOO-CV) procedure used to select the optimal number of components (using BIC) and to tune the sparsity parameter (`keepX`).

*"**For each candidate number of components (k), we employed a Nested Leave-One-Out Cross-Validation (Nested LOO-CV) framework... (2) for the remaining n-1 training participants, an inner LOO-CV loop tuned the keepX parameter (number of selected features...) using the tune.spls function from mixOmics... (4) the number of components yielding the lowest BIC was selected for final model building.**"*

**R2.27:** P.14 *"Socio-demographic testing indicated that most participants had a university education, were not married, were female, and were religious. The Wilcoxon test indicated that there was a significant difference between males and females in empathy scores. Further details can be found in Table 1."* — Add numbers or reference table! And the parameter estimates for the significant difference. Was sex incorporated as a confound?

**Response:** thanks very much for this insightful comment\! We have updated the Results section to include the specific test statistics for the gender comparison directly in the table. We also explicitly confirmed in the text that gender was included as a covariate in all subsequent analyses to control for this difference.

*"The Wilcoxon test indicated that there was a significant difference between males and females in empathy scores **with medium effect size. Gender was subsequently included as a covariate in all regression models (except SPLS) to control for this potential confound.** Further details on socio-demographic differences can be found in Table \@ref(tab:socdemtab)."*

**R2.28:** p.16 *"In contrast with our second hypothesis (H2), there was no significant association between right insula and cortical thickness: B = -0.64; 95% CI [-4.97, 3.70]; SE = 2.17; p = 0.770. F"* — this is miswritten yes?

**Response:** thanks very much for spotting this error\! You are absolutely correct; the sentence was miswritten. It was intended to describe the association between cortical thickness in the right insula and *empathy*, rather than between the insula and cortical thickness. We have corrected the sentence to clearly state that there was no significant association between cortical thickness in the right insula and empathy.

*"In contrast with our second hypothesis (H2), there was no significant association **between cortical thickness in the right insula and trait emotional empathy**: B = -0.64; 95% CI [-4.97, 3.70]; SE = 2.17; p = 0.770.*"

**R2.29:** "left ACC" — should clarify dorsal ACC. Left insula looks more like IFG.

**Response:** thanks very kindly for this anatomical refinement! We have updated the terminology to refer to the dorsal Anterior Cingulate Cortex (dACC) and acknowledged the proximity of the left insula coordinates to the IFG.

Methods:
*"The Regions of Interest (ROI) analysis focused on the two structures: bilateral insula ... and the **left dorsal Anterior Cingulate Cortex (dACC)**... **We also acknowledge that the left insula coordinate is located in close proximity to the Inferior Frontal Gyrus (IFG).***"

Abstract:
*"The Regions of Interest (ROI) tested within these hypotheses included bilateral insula and **dorsal Anterior Cingulate Cortex (dACC)**... In addition, there was a negative association between cortical thickness in the **left dACC** and trait emotional empathy..."*

**R2.30:** p.19 *approximately 74% of participants' scores in the TEQ,* — this seems misphrased.

**Response:** thanks very much for this correction! We have corrected the text to accurately reflect that while the model had moderate fit on training data, it failed to generalize.

*"...The SPLSR models showed moderate training fit ($R^2$ ≈ 60% in gyrification) but **failed to generalize to unseen data, with negative cross-validated $Q^2$ values across all 3 cortical features.**"*

**R2.31:** P.21 *"all regions were positively related to empathy (Figure 4). Component loadings across the three cortical measures are reported in Supplementary Material 2"* — Is thickness generally orthogonal to these depth and gyrus-based measures? How are you comparing efficacy across approaches?

**Response:** thanks very much for this insightful comment! To compare efficacy across approaches, we trained separate SPLSR models for each feature type and evaluated them using nested cross-validation. Our results indicated that all three approaches failed to generalize (Q2 < 0).

*"Although in-sample fit appeared moderate for some models ..., out-of-sample performance under leave-one-out cross-validation was poor. **Cross-validated predictive performance was worse than a mean-only baseline, with negative $Q^2$ values for all models**..."*

**R2.32:** P.22 *"derived from functional studies"* — The process of derivation should be desceibed in more detail.

**Response:** thanks very much for this helpful guidance\! We agree that the theoretical link between functional activation and our structural hypotheses needs to be explicit. We have inserted a detailed explanation into the **Statistical analysis** section, clarifying that our models were designed to test whether structural features in established functional empathy nodes (insula, dACC) predict trait empathy.

*"**These hypotheses were predicated on the assumption that the structural integrity of brain regions consistently recruited during functional state empathy tasks—specifically the bilateral insula and dACC (Fan et al., 2011; Lamm et al., 2011)—would predict individual differences in trait emotional empathy.**"*

**R2.33:** *We found a negative association between the cortical thickness of the left insula, ACC, and empathy.* — I thought it was positive!

**Response:** thanks very much for this comment! You are right; our initial hypothesis predicted a positive relationship, but our data revealed a negative one. We have added a clarifying statement to the Results section.

*"Linear mixed effect models showed that contrary to our Hypothesis (H1), there was a significant negative association between the cortical thickness of the left insula and empathy score... **meaning that lower cortical thickness was associated with higher trait emotional empathy.**"*

**R2.34:** *"could be explained by the fact that the study of Massey et al. focused on the cognitive aspect of empathy, while the present study was interested in emotional empath"* — This should be front and center in abstract, intro, etc. As it is a major confound otherwise. This is not an "empathy" predicting study per se.

**Response:** thanks very much for this critical observation\! We fully agree that precision regarding the construct is essential to avoid confounds and misleading comparisons. We have revised the Title, Abstract, and Introduction to consistently use the specific term **"**trait emotional empathy**"** instead of the generic "empathy." This ensures the reader understands the specific scope of our study immediately.

Title:   
*"Predicting the degree of **trait emotional empathy** from cortical features..."*

Abstract (Background):   
*"To overcome these limitations, we used Surface-Based Morphometry (SBM) to investigate the relationship between cortical features such as sulcal depth and **trait emotional empathy** for the first time."*

Background:  
*"Currently, there is no study **that explores** associations between **trait emotional empathy** and either gyrification or sulcal depth of cortical regions."*

**R2.35:** P.23 *"ne possible explanation could be that the present study focused on empathy as a trait, whereas functional studies focused on empathy as a state (Lang et al., 2011; Masten et al., 2011)."* — Well you used ROI's associatd with state empathy....so you had an unspoken hypithesis that state and trait empathy would be cross related.

**Response:** thanks very much for this sharp observation\! We fully agree. Our selection of ROIs was indeed driven by the assumption that the neural networks underlying state empathy would also underpin trait empathy. We have revised the Discussion to explicitly acknowledge this premise. We clarify that while we found the expected *overlap* in the involved regions (confirming the cross-relation), the *directionality* of the structural relationship (negative) differed from the functional relationship (positive), suggesting a complex structure-function link rather than a lack of relation.

*"**While our ROI selection was predicated on the hypothesis that state and trait emotional empathy share a common neural basis, our results suggest that the nature of this association differs between modalities.** One possible explanation could be that the present study focused on empathy as a trait, whereas functional studies focused on empathy as a state... **Specifically, efficient neural processing in these shared regions—manifesting as high activation during state empathy—might be structurally supported by cortical pruning (thinner cortex) in trait emotional empathy.**"*

**R2.36:** *"Eres et al. (2015) found a slight correlation between right insula and empathy (r=0.23) using 176 participants with a pvalue being close to the significance threshold (p-value=0.021). Thus, it is possible that neither our study (n=62) nor Banissy et al. (2012), with 118 participants, were able to detect such a small effect which was on a border of significance threshold as compared with high powered study of Eres et al. (2015)."* — you would want to compare effect sizes. also clarify cognitive/affective, state trait empathy as you frequently just use "empathy" thorughout.

**Response:** thanks very much for this valuable suggestion\! We agree that discussing effect sizes provides a more robust explanation for the null findings than p-values alone. We have revised the Discussion to explicitly reference the small effect size reported by Eres et al. (2015) and the consequent power limitations of smaller studies. Furthermore, we have carefully reviewed this section to ensure that "empathy" is consistently qualified as **trait emotional empathy** to avoid ambiguity and distinguish it from cognitive or state empathy.

*"In contrast with our hypothesis (H2), we did not observe a significant relationship between the cortical thickness in the right insula and **trait emotional empathy**. ... Thus, it is possible that neither our study (n=62) nor Banissy et al. (2012), with 118 participants, possessed sufficient statistical power to detect such a small effect... **However, beyond statistical power, fundamental methodological differences likely play a significant role. For instance, Eres et al. (2015) utilized VBM, which is susceptible to partial volume effects, whereas our study employed SBM, yielding potentially different structural quantifications. Furthermore, variability in the empathy measures used across studies (e.g., IRI versus TEQ) may target slightly different facets of the construct, complicating direct comparison.**"*

**R2.37:** P.24 *"with empathy score."* — awkward writing.

**Response:** thanks very much for this stylistic improvement\! We agree that the phrasing was awkward. We have rephrased the sentence to be more fluid and precise, replacing "empathy score" with the specific construct being measured. After this modification, the text in the Discussion section looks as follows:

"*In our study, we also discovered that sulcus depth in the Superior Temporal Gyrus (STG) **was the strongest predictor of trait emotional empathy.***"

**R2.38:** P.25 *According to our results, sulcus depth is a more accurate predictor of empathy than cortical thickness.* — again, I don't see this in the study.

**Response:** thanks very much for this critical comment! You are correct. Our revised analysis using rigorous cross-validation (implemented in response to reviewer comments) showed that all features (including sulcal depth) failed to predict empathy scores on unseen data. We have retracted the claim of superiority.

Discussion:
*"**Regarding the machine learning analysis, while the predictive accuracy of cortical features was moderate on the training data, the cross-validated performance on out-of-sample data was poor.** Thus, morphometry alone did not support useful individual-level prediction of empathy score in this sample."*

**R2.39:** P.27 "neuroimaging techniques such as SBM" — technically an analysis technique

**Response:** thanks very much for this precise distinction\! We agree that SBM is an analysis method applied to neuroimaging data rather than an imaging technique itself. We have corrected the terminology in the Strengths and Limitations section.

*"First, advanced **neuroimaging analysis techniques** such as SBM were used to explore less-studied structural correlates of trait emotional empathy..."*

**R2.40:** *"Potential practical applications of our findings are mainly prognostic. After the model we trained is improved based on additional data, psychologists might use this model as a supplementary tool for empathy assessment. This might be especially useful in individuals who have difficulties expressing their emotions verba"* — There is evidence that cross-cohort approaches may be necessary for actual prognostic application.

**Response:** thanks very much for this important caveat! We have significantly revised this section to reflect the lack of generalization in our models and the need for cross-cohort validation.

*"At this stage, the practical implications of our findings are primarily research-oriented rather than clinical. **Although neuroimaging-based models of socio-emotional traits are sometimes discussed as promising assessment tools of the future, the present results do not support individual-level inference: whole-brain morphometry did not generalize under out-of-sample evaluation. Any clinical application would require strong external validation across cohorts...**"*

**R2.41:** P.28 *"There are three main implications for future research. First, our findings suggest a need for a paradigm shift in empathy research, moving beyond conventional linear models to explore more complex, nuanced relationships between brain structure and function."* — First time this is brouight up. And hardly the first usage of nonlinear or multivariate tecniques, which are, in fact, in vogue. .

**Response:** thanks very much for this valid criticism! We have moderated this statement.

*"There are three main implications for future research. First, **research focusing on individual-level prediction of empathy score should treat out-of-sample performance as the primary criterion for model usefulness**. Second, future studies should test whether white-matter organization... relates to trait emotional empathy."*

---

**Reviewer 3**

**R3.1:** "Overall, the manuscript provides a clear and coherent analysis of the structural correlates of trait emotional empathy."

**Response:** thanks very much for this encouraging feedback\! We are delighted that you found our manuscript to be clear and coherent. We appreciate the time you took to review our work and are glad that the focus on trait emotional empathy was communicated effectively.

**R3.2:** Introduction: The manuscript should better explain why findings from state-empathy fMRI studies are used to formulate hypotheses about trait empathy measured with a self-report scale.

**Response:** thanks very much for this helpful comment\! We agree that the theoretical bridge between functional state empathy and structural trait empathy was implicit. We have added a paragraph to the Introduction to explicitly justify this rationale. We posit that the neural architecture supporting the momentary experience of empathy (state) serves as the foundation for the stable disposition to experience it (trait), thereby justifying the use of functional ROIs for our structural hypotheses.

*"Thus, to fill this knowledge gap, our study had two aims. First, to verify research hypotheses **grounded in the assumption that the neural mechanisms underlying the momentary experience of empathy (state) are intrinsically linked to the stable disposition to experience empathy (trait). Specifically, we posited that the structural properties of brain regions consistently recruited during state empathy tasks—specifically the bilateral insula and dACC—would predict individual differences in trait emotional empathy.**"*

**R3.3:** Introduction: The critique of VBM is relevant but presented at excessive length. The introduction would benefit from a more concise discussion that focuses specifically on the limitations of VBM that directly justify the adoption of SBM in the current study.

**Response:** thanks very much for this constructive suggestion\! We agree that the critique of VBM was disproportionately long. We have condensed this section to focus strictly on the key methodological limitations—specifically partial volume effects and the inability to capture subtle cortical features—that directly motivate the use of SBM in our study.

*"Along with the problematic measures of empathy, structural neuroimaging research on empathy has **often relied on Voxel-Based Morphometry (VBM). However, VBM is susceptible to partial volume effects... Furthermore, VBM lacks the sensitivity to discern subtle cortical features. These methodological problems can be bridged by Surface-Based Morphometry (SBM) (Dahnke et al., 2013), which offers a precise reconstruction of the cortical surface and allows for the extraction of specific features such as gyrification and sulcal depth.***"

**R3.4:** Methods: The description of the SPLSR feature selection procedure is not very clear to me. Although the manuscript notes that LOOCV was used for selecting relevant features, it does not clearly explain how sparsity was determined, how features were retained or discarded in each cross-validation iteration, or how the final set of selected features was derived from the LOOCV process. It will be nicer if the authors could describe this procedure in more detail.

**Response:** thanks very much for this helpful request for clarification! We have expanded the Methods section to explicitly describe the Nested LOO-CV process and the tuning of the sparsity parameter (`keepX`).

*"**For each candidate number of components (k), we employed a Nested Leave-One-Out Cross-Validation (Nested LOO-CV) framework... (2) for the remaining n-1 training participants, an inner LOO-CV loop tuned the keepX parameter... using the tune.spls function from mixOmics... (4) the number of components yielding the lowest BIC was selected for final model building.**"*

**R3.5:** Results: The interpretation of the SPLSR results is not entirely accurate. The manuscript describes the model as “predicting 74% of participants”, which misrepresents what SPLSR performance metrics (such as R²) actually indicate. These values reflect the proportion of variance explained by the model, not the proportion ofindividuals whose scores can be predicted.

**Response:** thanks very much for this precise statistical correction! We have corrected the text to reflect the outcome of our revised analysis. We clarified that while the model had moderate in-sample fit ($R^2$), it failed to generalize to unseen data (negative $Q^2$).

*"The SPLSR models showed moderate training fit ($R^2$ ≈ 60% in gyrification) but **failed to generalize to unseen data, with negative cross-validated $Q^2$ values across all 3 cortical features.**"*

**R3.6:** Results: The sulcal depth findings highlight the superior temporal gyrus as the strongest predictor, but the specific parcels (from the Schafer 600-parcel atlas) contributing to this effect are not reported.

**Response:** thanks very much for this attention to detail! However, given that our rigorous cross-validation (implemented during revision) showed that the SPLSR models failed to generalize to unseen data (Q² < 0), we have removed the text interpreting specific predictors (such as STG) from the main results to prevent drawing conclusions from an overfitting model. Regression coefficients are now provided only in Supplementary Materials for descriptive purposes.

**R3.7:** Discussion: The interpretation of the negative association between empathy and cortical thickness in the left insula and ACC could benefit from a more cautious tone. While comparisons with previous studies are helpful, the manuscript may overstate the contrast between state- and trait-empathy findings without fully considering alternative explanations such as measurement differences or sample size limitations.

**Response:** thanks very much for this thoughtful recommendation\! We agree that while the state vs. trait distinction is a plausible framework, it should not be presented as the sole explanation for the findings. We have revised the Discussion to adopt a more cautious tone, explicitly acknowledging that methodological factors—such as heterogeneity in measurement tools and varying statistical power—likely contribute to the discrepancies observed in the literature.

*"**However, we interpret this distinction with caution. Methodological heterogeneity, such as the use of different measurement tools (e.g., TEQ vs. IRI) or variations in sample size and statistical power across studies, may also contribute to the observed discrepancies.**"*

**R3.8:** Discussion: The discussion of non-linear effects is interesting but somewhat speculative. It would be helpful for the authors to more clearly distinguish empirical findings from theoretical conjectures and to highlight the need for replication in larger samples.

**Response:** thanks very much for this constructive feedback\! We agree that our interpretation of the non-linear effects relies on analogies to other fields (e.g., BMI studies) rather than direct biological evidence from our sample. We have revised the **Discussion** to explicitly label these interpretations as speculative hypotheses. We have also added a strong caveat emphasizing that because this is the first study to report such non-linear associations with empathy, replication in larger, independent samples is essential.

*"In a similar way, we **hypothesize** that a certain level of thickness in the left insula is beneficial for trait emotional empathy, but beyond that level, the relationship changes. **However, we emphasize that this interpretation implies a theoretical mechanism that extends beyond our current investigation. Given the exploratory nature of our non-linear analysis, these findings should be considered preliminary and require replication in larger, independent samples to determine their stability.**"*

**R3.9:** Discussion: The comparison with prior studies could be more balanced. Some discrepancies are attributed mainly to sample size, but other methodological differences (e.g., differing empathy measures, SBM vs.VBM methods) should also be acknowledged.

**Response:** thanks very much for this comprehensive suggestion\! We agree that attributing discrepancies solely to sample size is an oversimplification. We have expanded the discussion regarding the conflicting findings (particularly concerning the right insula) to explicitly acknowledge that differences in morphometric techniques (VBM vs. SBM) and assessment tools (IRI vs. TEQ) are likely contributing factors.

*"**However, beyond statistical power, fundamental methodological differences likely play a significant role. For instance, Eres et al. (2015) utilized VBM, which is susceptible to partial volume effects, whereas our study employed SBM, yielding potentially different structural quantifications. Furthermore, variability in the empathy measures used across studies (e.g., IRI versus TEQ) may target slightly different facets of the construct, complicating direct comparison.**"*
