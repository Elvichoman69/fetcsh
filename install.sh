#!/bin/sh
install ()
{
    mkdir /home/$USER/.fetcsh &&
    echo "created .fetcsh directory in users home"
    cp -r ./ascii /home/$USER/.fetcsh && 
    cp -r ./colors /home/$USER/.fetcsh &&
    echo "copied files to said directory"
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    echo "copied binary into path"
    echo "fetcsh installed succesfully" 
}
update ()
{
    rm -r /home/$USER/.fetcsh/ascii &&
    rm -r /home/$USER/.fetcsh/colors &&
    echo "deleted existing fetcsh files in /home"
    sudo rm /usr/local/bin/fetcsh &&
    echo "deleted existing executable"
    cp -r ./ascii /home/$USER/.fetcsh &&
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
passed_an_option=0
done
if [ "passed_an_option" = 0 ]
then
    echo "Error, you must pass an option "
    help
fi

