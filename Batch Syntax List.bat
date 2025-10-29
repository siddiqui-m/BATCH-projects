::This is the intro library to Batch Programming By Sid
::These are just basic commands, but the syntax remains the same, you can copy paste from here.

::To write a comment on the file (that will not run as code)
Write :: before the comment to mark as comment

::Change Display Mode (Start ALL programs with OFF)
:: ON means every command will be shown in the console window
:: OFF means only input seeking comands and outputs will be shown in the console window
@echo <ON/OFF>

::Change the Header in the CMD Window
Title <TitleName>

::To exit current CMD Window
Exit

::To start a new cmd window
Start

::To clear the screen of all previous output. (Clear screen)
cls

::To exit created CMD Window
::Window Number is number of CMD started. First In First Out Basis
Exit <WindowNumber>

::To start a New Browser Tab
Start www.whatever-the-link-you-want.com

::To launch a program (or any software)
Start /d "<Path file to directory/folder>" "<Name of the Executable/Program>"

:: To set up a checkpoint (for you to tell your code to go back and forth from specific place in the code)
:FlagName

::To tell to move to specific checkpoint
goto :FlagName

::Delare a wait, requires human to interact (Press any key to continue)
Pause

::Display Output (On the console window)
echo "What ever you want to write including %VariableName% ."

::Write down Output into Text File
echo %VariableName% > Text.txt

::Declare Variable
set VariableName = <Amount>

::Declare Input Variable as a prompt
set /p VariableName = "<Prompt>"

::Generate a random 5 digit number
%random%

::Declare a Boolean Checkpoint (<Y/N>)
@echo OFF
    :CheckpointStart
    set /p checkpoint == "Is the task done? <Y/N>"
        if %checkpoint% == Y goto :CheckpointComplete
        if %checkpoint% == N goto :CheckpointIncomplete
            else 
            echo "Error. Please only enter "Y" or "N"."
            Pause
            goto :CheckpointStart
    :CheckpointComplete
:CheckpointIncomplete

::Declare Username and Password With Unlimited Repeat Tries
@echo OFF
    :Username
    set /p uservariable == "Please enter your username:"
        if %uservariable% == "Username" goto :Password
        else echo "The Username is incorrect. Try Again"
        Pause
        goto :Username
    :Password
    set /p passwordvariable == "Please enter your password:"
        if  %passwordvariable% == "Password" goto :FlagName
        else echo "The Password is incorrect. Try Again"
        Pause
        goto :Password
:FlagName

::Setting up a ASCII display of the pirate logo. (Skull and crossbones)
color 0a
echo.
echo =======================================
echo "                                     "
echo "                                     "                                                                                                                                                               
echo "           ..#@@@@@@@@#:.            "
echo "          .#@@@@@@@@@@@@$.           "
echo "         .*@@@@@@@@@@@@@@#.          "
echo "         .#@@@@@@@@@@@@@@@.          "
echo "          +@@@@@@@@@@@@@@*.          "
echo "          .@@*+*@@@@*+*@@.           "
echo "          +$   ..@@..  .#*           "
echo "          :@@+#@@-:@@#+@@-           "
echo "       ... .:.#@@+*@@#.... .         "
echo "     ..@@#.  .+MMMMMM+.  .+@@:       "
echo "    .$@@@@#.. ..:--:..  .+@@@@@.     "
echo "     ...-*@@@*..     .+@@@$+--.      "
echo "           .-%@@#:.*@@@=..           "
echo "              .=@@@@=.               "
echo "           .+@@@+..+@@@=.            "
echo "    .:+*#$@@@-.     ..=@@@$*==..     "
echo "    .$@@@@=.            .+@@@@$.     "
echo "      .@@+               .*@@.       "
echo "       .                    .        "
echo =======================================
echo.

::Setting up a username and displaying it in good font.
:VariableName
    color 0a
    setlocal Enabledelayedexpansion 
    mode 80,30

    set /p nickname=Enter your nickname:
    pause
    cls
    echo.
    echo       +------------------+
    echo       ¦    %nickname%    ¦  
    echo       +------------------+
    pause