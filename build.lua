module = "cjkxspacing"

sourcefiles  = {module .. ".sty"}
installfiles = sourcefiles
unpackfiles  = {}
textfiles    = {"README.md", "LICENSE"}
typesetfiles = {module .. ".tex"}
typesetexe   = "pdflatex"
typesetopts  = "-interaction=nonstopmode -halt-on-error -file-line-error"
typesetruns  = 2
packtdszip   = true
cleanfiles   = {module .. ".pdf", module .. "-ctan.zip", module .. ".tds.zip"}

checkengines   = {"pdftex"}
checkopts      = "-interaction=nonstopmode -halt-on-error -file-line-error"
checkruns      = 2
forcecheckruns = true
recordstatus   = true
