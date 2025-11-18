
# make sure you have these packages installed!
library(usethis)
library(devtools)

# create package associated with project root directory
# we can use here() from the here() package, that points to that
# directory
usethis::create_package(here::here(), open = FALSE)

# loading a package:
devtools::load_all(here::here())

# documenting a package
devtools::document(here::here())
# check it out
devtools::load_all(here::here())
?plot_cp
?get_width_ci

# # testing
# step 1: set up the testing folders etc
# https://testthat.r-lib.org/
library(testthat)
library(assertthat)
# set up testing folder, and create your first test
usethis::use_test("nameofyourtest")
# step 2: now add your tests in
# tests/testthat/nameofyourtest.R
# step 3: check if your tests pass
devtools::test(here::here())
