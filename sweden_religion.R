unique(Trends_VS_1981_2022_Rds_v4_1$COUNTRY_ALPHA)
table(Trends_VS_1981_2022_Rds_v4_1$S002VS[Trends_VS_1981_2022_Rds_v4_1$COUNTRY_ALPHA == 'FRA'])
table(Trends_VS_1981_2022_Rds_v4_1$COUNTRY_ALPHA, Trends_VS_1981_2022_Rds_v4_1$S002VS)
tab <- table(Trends_VS_1981_2022_Rds_v4_1$COUNTRY_ALPHA, Trends_VS_1981_2022_Rds_v4_1$S002VS)
tab[rowSums(tab > 0) >= 3, ]
swe <- subset(Trends_VS_1981_2022_Rds_v4_1, COUNTRY_ALPHA == "SWE")
c("S002VS", "S020", "X002", "F050", "F025", "F028") %in% names(swe)
table(swe$S020, swe$S002VS)
table(swe$F050, useNA = "ifany")
table(swe$F025, useNA = "ifany")
table(swe$F028, useNA = "ifany")
table(swe$S020, swe$F050)
c("F063", "A006") %in% names(swe)
table(swe$S020, swe$F063)
table(swe$S020, swe$A006)
table(swe$S020, swe$F025)
table(swe$S020, swe$F028)
years <- sort(unique(swe$S020))

believing <- sapply(years, function(y) {
  x <- swe$F063[swe$S020 == y & swe$F063 >= 1]
  round(mean(x >= 6) * 100, 1)
})

belonging <- sapply(years, function(y) {
  x <- swe$F025[swe$S020 == y & swe$F025 >= 0]
  round(mean(x > 0) * 100, 1)
})

practising <- sapply(years, function(y) {
  x <- swe$F028[swe$S020 == y & swe$F028 >= 1]
  round(mean(x <= 3) * 100, 1)
})

summary_swe <- data.frame(year = years, believing, belonging, practising)
summary_swe
m_bel <- lm(believing ~ year, data = summary_swe)
m_lng <- lm(belonging ~ year, data = summary_swe)
m_prc <- lm(practising ~ year, data = summary_swe)

pred_2036 <- data.frame(
  year = 2036,
  believing = round(predict(m_bel, newdata = data.frame(year = 2036)), 1),
  belonging = round(predict(m_lng, newdata = data.frame(year = 2036)), 1),
  practising = round(predict(m_prc, newdata = data.frame(year = 2036)), 1)
)
pred_2036

bt_bel <- round(predict(lm(believing ~ year, data = summary_swe[1:2, ]), newdata = data.frame(year = 2011)), 1)
bt_lng <- round(predict(lm(belonging ~ year, data = summary_swe[1:2, ]), newdata = data.frame(year = 2011)), 1)
bt_prc <- round(predict(lm(practising ~ year, data = summary_swe[1:2, ]), newdata = data.frame(year = 2011)), 1)
c(believing_2011_pred = bt_bel, belonging_2011_pred = bt_lng, practising_2011_pred = bt_prc)
dir.create("figures", showWarnings = FALSE)

plot_forecast <- function(var_name, title_text, ylab_text) {
  y_obs <- summary_swe[[var_name]]
  y_2036 <- pred_2036[[var_name]]
  years_all <- c(summary_swe$year, 2036)
  vals_all <- c(y_obs, y_2036)
  
  plot(summary_swe$year, y_obs, type = "b", pch = 19, lwd = 2, col = "navy",
       xlim = c(1995, 2038), ylim = c(0, 100),
       main = title_text, xlab = "Year", ylab = ylab_text)
  lines(c(2011, 2036), c(y_obs[3], y_2036), lty = 2, lwd = 2, col = "firebrick")
  points(2036, y_2036, pch = 17, cex = 1.4, col = "firebrick")
  text(years_all, vals_all, labels = paste0(vals_all, "%"), pos = 3, cex = 0.85)
  legend("topright", legend = c("Observed (WVS)", "Linear forecast to 2036"),
         col = c("navy", "firebrick"), lty = c(1, 2), pch = c(19, 17), bty = "n")
}

png("figures/believing_forecast.png", width = 1000, height = 700, res = 120)
plot_forecast("believing", "Sweden — Believing: Forecast to 2036", "God is important (6–10), %")
dev.off()

png("figures/belonging_forecast.png", width = 1000, height = 700, res = 120)
plot_forecast("belonging", "Sweden — Belonging: Forecast to 2036", "Religious affiliation, %")
dev.off()

png("figures/practising_forecast.png", width = 1000, height = 700, res = 120)
plot_forecast("practising", "Sweden — Practising: Forecast to 2036", "Monthly or more frequent attendance, %")
dev.off()

list.files("figures")
results_table <- data.frame(
  metric = c("Believing (F063: 6-10)", "Belonging (F025: >0)", "Practising (F028: 1-3)"),
  y_1996 = c(summary_swe$believing[1], summary_swe$belonging[1], summary_swe$practising[1]),
  y_2006 = c(summary_swe$believing[2], summary_swe$belonging[2], summary_swe$practising[2]),
  y_2011 = c(summary_swe$believing[3], summary_swe$belonging[3], summary_swe$practising[3]),
  backtest_2011 = c(bt_bel, bt_lng, bt_prc),
  forecast_2036 = c(pred_2036$believing, pred_2036$belonging, pred_2036$practising)
)
write.csv(results_table, "sweden_religion_summary.csv", row.names = FALSE)
results_table
