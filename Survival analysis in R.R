# Survival analysis in R
# Install packages if needed
# install.packages(c("knitr", "dplyr", "survival", "ggplot2", "here", "tibble"))
# install.packages("devtools")
# devtools::install_github("zabore/ezfun")
# install.packages(c("lubridate", "ggsurvfit", "gtsummary", "tidycmprsk"))
# install.packages("contrast")
install.packages("readr")

library(lubridate)
library(ggsurvfit)
library(gtsummary)
library(tidycmprsk)
library(knitr)
library(dplyr)
library(survival)
library(ggplot2)
library(tibble)


library(ggsurvfit)
library(survival)


# เรียกใช้งาน
library(readr)

# นำเข้าไฟล์
df_data <- read_csv("./data/data.csv")

# ตรวจสอบ
head(df_data)
View(df_data)


p <- survfit2(Surv(time, status) ~ vacc_gr_total, data = df_data) |>
  ggsurvfit(linewidth = 1) +
  add_confidence_interval() +
  add_risktable() +
  add_quantile(y_value = 0.6, color = "gray50", linewidth = 0.75) +
  scale_ggsurvfit()

# Any figure created with {ggsurvfit} can be customized using {ggplot2} functions.
p +
  # limit plot to show 8 years and less
  coord_cartesian(xlim = c(0, 1250)) +
  # update figure labels/titles
  labs(
    y = "Percentage Survival",
    title = "Recurrence by Time From Surgery to Randomization",
  )


survfit(Surv(time, status) ~ 1, data = df_data) %>% 
  tbl_survfit(
    times = 365.25 * 3,
    label_header = "**3-year survival (95% CI)**"
  )
