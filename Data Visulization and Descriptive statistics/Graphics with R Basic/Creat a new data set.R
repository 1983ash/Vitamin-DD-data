# Create a new dataset
devices <- structure(
  list(
    device = structure(
      c(1L, 1L, 2L, 2L, 3L, 3L),
      .Label = c("Desktop", "Mobile", "Tablet"),
      class = "factor"
    ),
    browser = structure(
      c(1L, 2L, 1L, 2L, 1L, 2L),
      .Label = c("Chrome", "Safari"),
      class = "factor"
    ),
    share = c(60, 40, 80, 20, 50, 50)
  ),
  .Names = c("device", "browser", "share"),
  row.names = c(NA, -6L),
  class = "data.frame"
)

write.csv(devices,"C:\\Users\\DR.Ayesha\\Documents\\R-Workshop\\Data Visulization and Descriptive statistics\\Graphics with ggplot2\\devices.csv")