import sys

if __name__=="__main__":
  file = sys.argv[1]
  text_extension = ".txt"
  if not file.endswith(".tex"):
    file_text = file + text_extension
    file +=".tex"
  else:
    file_text = file.replace(".tex", text_extension)
  section_files = list()
  print("Reading input file to find sections")
  with open(file, "r") as f:
    for line in f:
        if r"\input{" in line:
          section_file = line.rstrip().lstrip()[7:-1]
          if not section_file.endswith(".tex"):
            section_file += ".tex"
          section_files.append(section_file)
  print("The following sections were found: ", section_files)

  with open(file_text, "w") as of:
    for section in section_files:
      with open(section, 'r') as sf:
        print("copying content of section ", section, " to ", file_text)
        output_line = ""
        for line in sf:
          if "vspace" in line:
            line = "\n"
          if not line == "\n":
            line = line.replace(r"\noindent ", "").rstrip("\n").strip(" ")+" "
          output_line += line
        output_line = output_line.rstrip()+'\n\n'
        of.write(output_line)
