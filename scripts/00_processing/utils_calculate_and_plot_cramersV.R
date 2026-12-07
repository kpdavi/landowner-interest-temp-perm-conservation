#' Calculate and Plot Pairwise Cramér's V for Categorical Covariates
#'
#' This function iterates through all unique pairs of categorical / binary covariates, calculates Cramér's V (a strength-of-association measure for nominal variables), flags pairs exceeding a specified threshold, and generates a heatmap for visualization.
#'
#' @param data The input dataframe containing the covariates.
#' @param covariate_vector A character vector of column names (must be categorical or binary).
#' @param threshold The Cramér's V value above which a pair is flagged for high
#'   correlation (default is 0.5).
#' @return A list containing two elements:
#'   \describe{
#'     \item{results_table}{A tibble showing all pairwise comparisons (Covariate_1, Covariate_2, Cramers_V, P_Value) and a Flag_High_V column.}
#'     \item{heatmap_plot}{A ggplot object visualizing the Cramér's V matrix, colored by magnitude, with values displayed in white text.}
#'   }

calculate.and.plot.cramers.v <- function(data, covariate_vector, threshold = 0.5) {
  
  if (length(covariate_vector) < 2) {
    stop("Need at least two covariates for pairwise comparison.")
  }
  
  # 1. Calculate Cramér's V (Based on vcd::assocstats) ----
  pairs <- t(combn(covariate_vector, 2))
  
  v_results <- purrr::map_dfr(1:nrow(pairs), function(i) {
    var1 <- pairs[i, 1]
    var2 <- pairs[i, 2]
    
    # Create the contingency table
    contingency_table <- table(data[[var1]], data[[var2]])
    
    # Calculate association statistics (V)
    stats <- vcd::assocstats(contingency_table)
    
    # Extract V and P-value
    cramers_v_value <- stats$cramer
    p_value <- chisq.test(contingency_table)$p.value
    
    # Return a single-row tibble
    tibble::tibble(
      Covariate_1 = var1,
      Covariate_2 = var2,
      Cramers_V = cramers_v_value,
      P_Value = p_value
    )
  }) |>
    dplyr::mutate(
      Flag_High_V = ifelse(Cramers_V >= threshold, "**FLAG**", "OK")
    ) |>
    dplyr::arrange(dplyr::desc(Cramers_V))
  
  # 2. Create heatmap plot ----
  
  # Create a mirrored version for the full matrix
  v_table_plot <- v_results |>
    dplyr::mutate(
      Covariate_1_mirrored = Covariate_2,
      Covariate_2_mirrored = Covariate_1
    )
  
  v_table_full <- dplyr::bind_rows(
    dplyr::select(v_table_plot, Covariate_1, Covariate_2, Cramers_V, Flag_High_V),
    dplyr::select(v_table_plot, Covariate_1 = Covariate_1_mirrored, Covariate_2 = Covariate_2_mirrored, Cramers_V, Flag_High_V)
  )
  
  all_vars <- unique(c(v_table_full$Covariate_1, v_table_full$Covariate_2))
  v_table_full$Covariate_1 <- factor(v_table_full$Covariate_1, levels = all_vars)
  v_table_full$Covariate_2 <- factor(v_table_full$Covariate_2, levels = rev(all_vars))
  
  # Plot creation
  plot_out <- ggplot(v_table_full, aes(x = Covariate_1, y = Covariate_2, fill = Cramers_V)) +
    geom_tile(color = "white") +
    
    # Text color set to white
    geom_text(aes(label = round(Cramers_V, 2)), color = "white", size = 3.5) + 
    
    scale_fill_viridis_c(
      name = "Cramér's V",
      limits = c(0, 1),
      option = "D" # Use default viridis scale
    ) +
    
    labs(
      title = paste("Collinearity check - nominal variables"),
      subtitle = bquote(
        "Variables with Cramér's V" ~ symbol("\263") ~ .(threshold) ~ "are considered moderately correlated"
      ),
      x = NULL,
      y = NULL
    ) +
    theme_bw() +
    theme(
      axis.text.x = element_text(angle = 45, hjust = 1),
      panel.grid.major = element_blank(),
      panel.border = element_blank(),
      legend.position = "right"
    )
  
  # 3. Return both objects ----
  return(list(
    results_table = v_results,
    plot_heatmap = plot_out
  ))
}
