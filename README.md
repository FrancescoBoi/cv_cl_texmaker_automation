# General description
This project automates the generation of resume' and cover letter in latex and texmaker using scripts.

Next step: show the pdf inside the texmaker pdf viewer.

# Resume
The main file is `CVInSections/BoiFCVFull.tex`. This tex file inputs other file under `CVInSections/sections`.
The texmaker build process uses a shell script to customise the compilation: it will first call pdflatex to make a first compilation (without the bibliography), then build the bibliography, then call again the pdflatex to add the bibliography in the pdf.
In TexMaker go to `User/USerCommands/Edit User Commands`, give the command a name in `Menu Item`(i.e., CV pdf) and paste the global path of the `CVInSections/move_pdf.sh` script, for example in Ubuntu something like `/home/<user>/path/to/folder/CVInSections/move_pdf.sh %.tex`.

All build files are put in a build folder and the pdf is moved from here to the path of the tex file.

# Cover letter
The main file is `CLInSections/BoiF_CL_reformatted.tex`. This tex file inputs other file under `CLInSections/.sections`.
This texmaker build process uses a shell script to customise the compilation: it will first call pdflatex to make a first compilation (no bibliography in the cover letter), then movie the generted pdf from the generated build folder to the tex and also create a plain text version of the cover letter by calling a python script from the bash.
In TexMaker go to `User/USerCommands/Edit User Commands`, give the command a name in `Menu Item`(i.e., CL pdf) and paste the global path of the `CLInSections/move_pdf.sh` script, for example in Ubuntu something like `/home/<user>/path/to/folder/CLInSections/move_pdf.sh %.tex`.

All build files are put in a build folder and the pdf is moved from here to the path of the tex file and a plain text file cover letter is generated in addition.

