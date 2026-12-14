c1=c(1:10)
c2=seq(5,50,5) 
c3=c(5, 10, 15, 20, NA, 30, 35, NA, 45, 50)
stdError <- function(x) sqrt(var(x) / length(x))
V1 = c(length(C1),sum(is.na(C1)),mean(C1),stdError(C1),sd(C1),min(C1),median(C1),max(C1))
V2 = c(length(C2),sum(is.na(C2)),mean(C2),stdError(C2),sd(C2),min(C2),median(C2),max(C2))
V3 = c(length(C3),sum(is.na(C3)),mean(C3),stdError(C3),sd(C3),min(C3),median(C3),max(C3))
C1 <- 1:10
C2 <- seq(5, 50, by = 5)

stdError <- function(x) sqrt(var(x) / length(x))

stat_summary <- function(x) {
  data.frame(
    N       = sum(!is.na(x)),
    N_miss  = sum(is.na(x)),
    Mean    = mean(x, na.rm = TRUE),
    SE_Mean = stdError(x),
    StDev   = sd(x, na.rm = TRUE),
    Minimum = min(x, na.rm = TRUE),
    Median  = median(x, na.rm = TRUE),
    Maximum = max(x, na.rm = TRUE)
  )
}

df <- rbind(
  C1 = stat_summary(C1),
  C2 = stat_summary(C2)
)

View(df)