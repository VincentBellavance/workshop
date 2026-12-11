# Year of a date written "2004-7-15", "2005-7", or "2006"
get_year <- function(date) {
  as.integer(substr(date, 1, 4))
}