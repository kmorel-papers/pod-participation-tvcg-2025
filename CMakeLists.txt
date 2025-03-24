cmake_minimum_required(VERSION 3.29)

project(POD_PARTICIPATION_TVCG_2025 NONE)

include(UseLATEX.cmake)

file(GLOB sections
  RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
  CONFIGURE_DEPENDS
  sections/*
  )

# Normally, you would use IMAGE_DIRS to glob for you. However, there are two
# problems with IMAGE_DIRS. First, it does not do a recursive glob, and there
# are several subdirectories. Second, having two image files with the same
# name but different extensions messes up the UseLATEX target dependencies.
# Thus, you have to specify them as simple inputs (bypassing the image
# conversion).
file(GLOB_RECURSE figures
  RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
  CONFIGURE_DEPENDS
  figs/*
  )

add_latex_document(main.tex
  INPUTS defs.tex ${sections} ${figures}
  BIBFILES main.bib
  FORCE_PDF
  )