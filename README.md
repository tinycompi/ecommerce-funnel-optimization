# Warby Parker Marketing Funnel & A/B Test Analysis

*Note: This project utilizes a simulated dataset to demonstrate advanced SQL funnel analysis, A/B testing evaluation, and strategic revenue projection.*

This project analyzes the user purchase funnel for Warby Parker to identify friction points and evaluate a Home Try-On A/B test. The analysis identifies a clear path to projecting a 90.6% increase in total purchase volume.

## Executive Presentation
Below are key highlights from the funnel optimization strategy. 
**[Click here to view the full 13-slide Warby Parker Funnel Strategy Presentation (PDF)](https://github.com/user-attachments/files/31085872/Warby.Parker.Funnel.Strategy.Optimization.Final.pdf)**

### Identifying Critical Friction
![Funnel Friction](https://github.com/user-attachments/assets/92967e30-e1ae-4302-b2a3-333c7feba812)

### Economic Impact Projection
![Sales Lift Projection](https://github.com/user-attachments/assets/7c6d9a8a-04c0-4486-b153-04f16552e4c4)

## Strategic Business Insights
By utilizing SQL window functions to track stage-to-stage attrition[cite: 2], two primary friction points were identified:
* **Q3 (Shapes) - 20% Drop-off:** Driven by "Aesthetic Uncertainty" as users struggle to identify suitable frames[cite: 2].
* **Q5 (Eye Exam) - 25% Drop-off:** Driven by "Logistical Burden" when users are forced to input precise clinical dates during casual shopping[cite: 2].

**A/B Test Success:** The 5-pair Home Try-On variant proved to be a statistically significant winner, converting at 79% compared to the 53% conversion rate of the control group[cite: 2].

## Strategic Recommendations
To achieve the projected 90.6% sales lift and $40,579 in revenue growth, the following actions are recommended[cite: 2]:
1. **Standardize the 5-Pair Trial:** Deploy the winning variant as the baseline offering[cite: 2]. 
2. **Implement AR Visual Guides:** Deploy augmented reality overlays at Q3 to bridge the face-shape visualization gap[cite: 2].
3. **Intent Recovery at Q5:** Allow flexible date entry or a "Remind Me Later" option to keep high-intent users in the funnel[cite: 2].

## Technical Skills Highlighted
* **Advanced Aggregation:** Utilizing SQL window functions to isolate stage-to-stage attrition[cite: 2].
* **A/B Test Evaluation:** Establishing trial-to-purchase funnels using `LEFT JOIN` logic to isolate variables[cite: 2].
* **Financial Modeling:** Translating funnel conversion metrics into tangible revenue and volume projections[cite: 2].
