source("R/00_utils.R")

message_box("STEP 1/5: Download NHANES (P_ only)")
source("R/01_download_nhanes.R")
nhanes_download()

message_box("STEP 2/5: Read XPT and save unified RDS (P_ only)")
source("R/02_read_xpt.R")
d <- read_all_nhanes()
dir_create("data","derived")
saveRDS(d, "data/derived/nhanes_all.rds")

message_box("STEP 3/5: Build crosswalk (Berryman ingredient-level)")
source("R/03_fndds_sr28_berryman.R")
build_fndds_sr28_crosswalk_berryman("data/derived/nhanes_all.rds")

source("R/04_amino_acid_intake.R")
compute_daily_aa_mg("data/derived/nhanes_all.rds")

message_box("STEP 5/5: Build GERD outcome (Rx-based) + run analysis")
source("R/05_gerd_outcome.R")
build_gerd_outcome("data/derived/nhanes_all.rds")

source("R/06_analysis_models.R")
run_analysis()

message_box("ALL DONE")
