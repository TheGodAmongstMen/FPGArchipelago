#!/bin/bash

pdflatex FPGArchipelago.tex
pdflatex FPGArchipelago.tex
rm *.aux *.log *.toc *.out
