OPTIONS (SKIP=1)
LOAD DATA
INFILE 'data/raw/visa-matrix.csv'
BADFILE 'data/raw/visa-matrix.bad'
DISCARDFILE 'data/raw/visa-matrix.dsc'
APPEND
INTO TABLE VISA_STAGING
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
  col01, col02, col03, col04, col05, col06,
  col07, col08, col09, col10, col11, col12,
  col13, col14, col15, col16, col17, col18,
  col19, col20, col21, col22
)