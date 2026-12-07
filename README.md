# fetcsh
>_a simply useless fetch script_
## about
Fetcsh is a simple, modular, and extensible fetcsh script written completely (including configuration
 and misc. files) in POSIX shell.
All needed files add up to about 250 lines of code; it is small but mighty.
Fetcsh includes a config system letting you create your own modules for the output and make this simple
program do anything you you like.
  ### the program
   fetcsh on itself is a 150 line shell script, giving you a basic output showing the os name and kernel;
    it depends only on the coreutils.
  ### the config
   The config file is also a shell script, being sourced by the main program on runtime.
   Each module is a function, declared and ran in the config file, that sets a variable
  to be printed in the output seccion bellow. The output, likewise is a function
  composed of printf statements, letting you control the fine grain of your output, down
  to the formating.
  The config lacks a lot of abstraction; you interact directly with part of the code.
  ### the ascii/colors
  the ascii files are plain text stored in .fetcsh/ascii, so it is remarkably simple
  to add your own for a more personalized output.
  The colors are yet again shell scripts, sourcing color variables from the colors-master
  file in .fetcsh/colors.
### ----
  It all adds up to an extremely customizable program to suit your needs, which only needs
you to know shell to configure and personalize it.
At this momment, it isn't all that polished, but I plan on bettering and expanding it! 
<img width="714" height="673" alt="imagen" src="https://github.com/user-attachments/assets/05f5b645-934c-4f7d-8ccf-7bfbe54c15ba" />

