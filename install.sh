#!/bin/sh
install ()
{
    mkdir /home/$USER/.fetcsh &&
    echo "created .fetcsh directory in users home"
    cp -r ./ascii /home/$USER/.fetcsh && 
    cp -r ./colors /home/$USER/.fetcsh &&
    cp -r ./config /home/$USER/.fetcsh &&
    echo "copied files to said directory"
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    echo "copied binary into path"
    echo "fetcsh installed succesfully"
}
    read -p "do you wish to edit relevant config files? [y,n]" confirm
	if [ "confirm" = "y" ]
		then
		$EDITOR /home/$USER/.fetcsh/config/package-conf
	elif [ "confirm" = "n" ]
		then
		echo "finnished"
	else
		echo "invalid option"
		
    fi 

update ()
{
    rm -r /home/$USER/.fetcsh/ascii &&
    rm -r /home/$USER/.fetcsh/colors &&
    echo "deleted existing fetcsh files in /home"
    sudo rm /usr/local/bin/fetcsh &&
    echo "deleted existing executable"
    cp -r ./ascii /home/$USER/.fetcsh &&
    cp -r ./colors /home/$USER/.fetcsh &&
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin && 
    echo "copied new files over"
    echo "fetcsh updated succesfully"
}
help ()
{
    echo "fetcsh install script"
    echo "-i: install fetcsh"
    echo "-u: update fetcsh"
    echo "-h: show help message"
    echo "-U: uninstall fetcsh"
}
uninstall ()
{
	read -p "are you sure? [y,n] " confirm
	if [ "$confirm" = "y" ]
		then
		rm -r /home/$USER/.fetcsh &&
		echo "deleted files in /home"
		sudo rm /usr/local/bin/fetcsh &&
		echo "deleted executable"
		echo "fetcsh uninstalled succesfully"
	elif [ "$confirm" = "n" ]
		then
		echo "aborting"
	else 
		echo "invalid option"
		uninstall
	fi
}
echo "
  __      _           _       _           _        _ _           
 / _| ___| |_ ___ ___| |__   (_)_ __  ___| |_ __ _| | | ___ _ __ 
| |_ / _ \ __/ __/ __| '_ \  | | '_ \/ __| __/ _  | | |/ _ \  __|
|  _|  __/ || (__\__ \ | | | | | | | \__ \ || (_| | | |  __/ |   
|_|  \___|\__\___|___/_| |_| |_|_| |_|___/\__\__,_|_|_|\___|_|   
V0.2"
while getopts "uihU" option; do
    case $option in
        u) #update
        passed_an_option=1
        update
        exit;;
        i) #install
        passed_an_option=1
        install
        exit;;
        h) #help
        help
        exit;;
	U) #uninstall
	uninstall
	exit;;
       \?) 
        echo "invalid option"
        help
        exit;;
    esac
done
printf "\033[31m[!!]\033[0m you must pass an option \n"
help
