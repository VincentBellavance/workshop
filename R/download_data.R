#' Download the raw data
#'
#' Downloads a file from a URL and saves it to `path`. The folder of `path`
#' is created when it is missing. The file is downloaded again at each call,
#' so it always matches the version online.
#'
#' @param url The URL of the file to download.
#' @param path The path, relative to the project root, where the file is
#'   saved, such as `"data-raw/round_goby_occurrences.csv"`.
#'
#' @return `path`, invisibly.
download_data <- function(url, path) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)

  status <- utils::download.file(url, destfile = path, mode = "wb")

  if (status != 0 || !file.exists(path) || file.size(path) == 0) {
    stop("The download of ", url, " failed or gave an empty file.")
  }

  invisible(path)
}
