🌍 Global Health & Immunization Data Analysis

A comprehensive global health analytics project analyzing vaccination coverage, mortality rates, and economic indicators across 100+ countries from 2015-2021. Built an intervention priority scoring system to support WHO/UNICEF resource allocation decisions.

📋 Project Overview

This project integrates 6+ datasets covering 100+ countries across 6 years (2015-2021) to understand the relationship between economic indicators, vaccination coverage, and health outcomes. I developed a composite risk scoring framework to identify high-priority countries requiring immediate intervention.

Key Metrics

- Countries Analyzed: 100+
- Time Period: 2015-2021
- Vaccines Tracked: 3 (DTP3, MCV1, ROTAC)
- Data Sources: 6+ integrated

🎯 Business Problem

International health organizations (WHO, UNICEF, GAVI) must allocate billions in resources across 100+ countries. However, data is scattered across multiple sources with no standardized risk measurement. This project provides a comprehensive analytics framework that integrates data, creates standardized risk metrics, and identifies priority intervention countries.

🔬 Methodology

1. Data Integration

- Merged 6+ datasets (GDP, Population, Mortality, 3 Vaccines)
- Handled missing values using ffill, bfill, interpolation, and median imputation

2. Feature Engineering
   Created 15+ critical features including:

- Risk Score - Composite health vulnerability metric
- Immunization Efficiency - Coverage achieved per mortality unit
- Mortality Gender Gap - Disparity between male/female mortality
- Coverage Gap - Vaccination coverage deficit
- Normalized Mortality - Scaled mortality rates for comparison

3. Risk Scoring Formula

Risk Score = (Coverage Gap × 0.4) + (Mortality Risk × 0.4) + (GDP Risk × 0.2)

4. Risk Classification

0 - 30 : Low Risk : Priority Level: Monitor
30 - 70 : Medium Risk : Priority Level: Plan interventions
70 - 100 : High Risk : Priority Level: Immediate action

📊 Key Findings

1.  GDP is the Strongest Health Predictor

- Lowest GDP quintile countries have 4-5x higher mortality
- Clear inverse relationship between GDP and health outcomes
- Economic development directly translates to better health infrastructure

2.  Mortality is #1 Risk Driver

Mortality Risk : 50-60%
Coverage Gap : 20-25%
GDP Risk : 15-20%

3. Vaccine Performance

DTP3 : Global Coverage - 87%
MCV1 : Global Coverage - 86%
ROTAC : Global Coverage - 85%

4. Consistent Performers

- Cuba: >90% coverage, <5% std deviation (5+ years)
- Argentina: >90% coverage, <5% std deviation
- New Zealand: >90% coverage, <5% std deviation

💡 Strategic Recommendations

Short-Term (Immediate)

- Intervene in top-priority countries identified by Intervention Priority scoring
- Target specific country-vaccine combinations needing urgent attention
- Focus on mortality reduction in high-risk nations

Long-Term (Systemic)

- Build systemic improvements in consistency and coverage
- Develop gender-targeted health programs
- Create predictive health risk models
- Implement real-time health monitoring systems

📈 Impact

✅ Identified top-priority countries requiring immediate intervention  
✅ Created data-driven resource allocation framework for WHO/UNICEF  
✅ Discovered GDP as strongest health predictor (4-5x mortality gap)  
✅ Highlighted gender disparity crisis in African countries  
✅ Built intervention priority scoring system  
✅ Developed 6 interactive Power BI dashboards

👤 Connect With Me

Progga Mitra
📧 Email: proggamitra9@gmail.com
🔗 LinkedIn: https://www.linkedin.com/in/proggamitra?utm_source=share_via&utm_content=profile&utm_medium=member_android

⭐ If you found this project useful, please give it a star!
🌍 Together, we can use data to save lives!
