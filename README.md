<a name="readme-top"></a>

# Lab 7: PowerShell Search and Report
Introduction

Lab 7 is nearly identical to Lab 2, except it is written in PowerShell, uses (almost) no UNIX/Linux tools to do its work, creates no temporary files and has redefined an "executable file". Just as in Lab 2, you will search a folder and produce a summary report.
	The specific requirements for how to obtain the list of file system objects and the definition of an executable file have changed in this assignment. Note the specific requirements below.
Requirements

Your script shall be named srpt.ps1, be located in the root of your repo and be marked executable. Here is how you execute your script:

./srpt.ps1 FOLDER

Example

    ./srpt.ps1 ~/testfiles

Your script shall inspect the file names of every file and directory in the folder represented by FOLDER and accumulate a count of each of the following file system objects:

    Every subdirectory (excluding FOLDER itself)

    Every file

    Every symbolic link

    Every file that is 365 days old or older (old files)

    Every file that is larger than 500,000 bytes (large files)

    Every graphics file (any file with suffix of .jpg, .gif or .bmp)

    Every temporary file (any file with a suffix of ".o")

    Every executable file (any file with a suffix of .bat, .ps1 or .exe)

    Total byte count of each file (exclude all symbolic links)

Your srpt.ps1 script shall produce a report in this format (note the exact spelling of the labels, the spacing and the commas in the numbers):

SearchReport host FOLDER date
Directories n,nnn,nnn
Files n,nnn,nnn
Sym links n,nnn,nnn
Old files n,nnn,nnn
Large files n,nnn,nnn
Graphics files n,nnn,nnn
Temporary files n,nnn,nnn
Executable files n,nnn,nnn
TotalFileSize n,nnn,nnn

Your srpt.ps1 script should exit with return code 0 (zero) after producing its report unless the FOLDER was not specified on the commandline. Do not use the Param verb in this assignment as it will cause cucumber tests to fail. If your script is executed without a FOLDER ($args.length -ne 1), issue this usage statement and exit with return code 1:

Usage: srpt.ps1 FOLDER

Additional Requirements

    You may call Get-ChildItem -Recurse -Path $args[0] once and only once to retrieve an array of all file system objects in the requested FOLDER. Save the results to an array variable and iterate across them with foreach. You may not call any external Linux programs except date and hostname.

    You may not create any temporary files (it should not be necessary)

    Do not "prompt" the user to enter any information. Use only the folder specified on the commandline.

    Use self-documenting variables to hold the counts.

    Do not name your variables the same as any reserved by PowerShell. The easiest way to avoid reserved variable names is to create variable names with two or three words in them, such as $fileCount and $totalFileSize. Review this list at https://docs.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables?view=powershell-7.

    Format counts with commas for readability. The following example will format the contents of integer variable $directoryCount with commas and no decimal places for printing as a string. To clarify, the parameter to ToString() is "N Zero".

Write-Host "Directories $($directoryCount.ToString("N0"))"

    Any file can also be a symbolic link, but it is counted only as a symbolic link.

    Hint: use getdate to obtain a date object, then .addDays(-365) to calculate the date 365 days in the past.

    Assume in these snippets that $f is an object returned from Get-ChildItem and 'l' is a lower case L.

    if ( ($f.GetType().Name -eq "FileInfo") -and ($f.mode -match 'l') ) 
    	# then $f is a symbolic link

    if ( ($f.GetType().Name -eq "FileInfo") -and ($f.mode -notmatch 'l') ) 
    	# then $f is a file

    if ( ($f.GetType().Name -eq "FileInfo") -and ($f.mode -notmatch 'l')
       -and ($f.length -gt 500000) ) 
    	# then $f is a large file

    if ( ($f.GetType().Name -eq "FileInfo") -and ($f.mode -notmatch 'l')
    	-and ($f.name -match '\.o$') ) 
    	# then $f is a temporary file

    if ( ($f.GetType().Name -eq "FileInfo") -and ($f.mode -notmatch 'l')
    -and ($f.name -match '\.jpg$|\.gif|\.bmp') ) 
    # then $f is a graphics file

    if ( $f.GetType().Name -eq "DirectoryInfo" ) 
    # then $f is a directory

    Output the date in the report header as produced by the Linux date utility. Use the program hostname to obtain and print the hostname in the report header. Do not use $Host. For example, here is how to obtain the current date from the date program and store it into variable $todaysDate:

    $todaysDate = & date

    Execution time is calculated from invocation and ends just before printing the summary report.

    Use whitespace and indenting to make your script readable.

    Add comments to your script to document your logic.

Clone your private repo on github.com

In the assignment module in Canvas, find the link to the Canvas page entitled "Clone your Lab 7 Repo", click on it and follow the instructions.
Use git to clone (download) a copy of your private repo to your local machine

To obtain a copy of your private repo, enter these commands:

 git clone https://github.com/cowancs3030<SEMESTER>/lab7-YOURGITHUBUSERNAME

 cd lab7-YOURGITHUBUSERNAME

Write and test srpt.ps1

Fire up your favorite text editor, and begin with your header:

#!/usr/bin/env pwsh
# (Your name)
# Lab 7 - PowerShell Search and Report
# CS 3030 - Scripting Languages

(Add your great code here)

Be sure to save your script as srpt.ps1 in the root folder of your repo.

    As you add features, test your script with a folder of file system objects, provided for your convenience, https://github.com/tcowan/cs3030lab7testfiles.git. This example assumes you cloned this repo into your home directory.

	Do not clone https://github.com/tcowan/cs3030lab7testfiles.git into the same folder as your Lab 7 repo. You end up with a subproject if you git commit it. You don’t want that.

In the example below, I have cloned this repo into my home directory and my current working directory is lab7-tcowan, my repo for Lab 7:

tedcowan@tedcowan:~/tmp/3030/lab7-tcowan$ ./srpt.ps1 ~/testfiles
SearchReport tedcowan.com /home/tedcowan/testfiles/ Wed 01 Jun 2022 08:16:26 PM MDT
Directories 12
Files 45
Sym links 0
Old files 0
Large files 2
Graphics files 4
Executable files 1
Temporary files 0
TotalFileSize 1,050,653

Depending on when you run your srpt.ps1 script using the test files, the number of Old Files may change.

Your script must successfully complete scanning the bigfiles folder in 30 seconds or less.
Verify with Cucumber

Test your program using Cucumber only AFTER you have run your program manually as above:

cucumber

	Cucumber for this lab generates a small random set of file system objects to fully test your program. Run cucumber at least 10 times to fully test your code. If any test fails even once, you have a bug.
Submit your assignment code for grading
	Remember, you must push your script in your private repo to github.com to receive any points, for all assignments in this course.

git add srpt.ps1
git commit -m"COMMIT MESSAGE"
git push origin master

Files created for this lab: srpt.ps1
Grading

Here is how you earn points for this assignment:
FEATURES 	POINTS

Must-Have Features

Script is named correctly and found in its proper place in your repo (in the root folder)
	

10

Script is executable
	

10

Required Features

Report header is in the correct format
	

10

Execution time is reported in seconds
	

10

Execution time is < 30 seconds for a large number of file system objects
	

40

Directory count is correct
	

10

File count is correct
	

10

Sym link count is correct
	

10

Old file count is correct
	

10

Large file count is correct
	

10

Graphics file count is correct
	

10

Temporary file count is correct
	

10

Executable file count is correct
	

10

Total file size is correct
	

10

Exit code is zero for normal execution
	

10

Exit code is 1 if the FOLDER is not specified on the commandline
	

10

A “Usage” statement is printed if the FOLDER is not specified on the commandine
	

10

Grand Total
	

200


--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
