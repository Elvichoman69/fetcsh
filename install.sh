#!/bin/sh
if [ "$(whoami)" = "root" ]
then
datadir="/root/.fetcsh"
else
datadir="/home/$USER/.fetcsh"
fi

install ()
{
		sudo chown -R $USER:$USER ./
		sudo chmod -R 777 ./
    mkdir "$datadir" &&
    echo "created .fetcsh directory in users home"
    cp -r ./ascii "$datadir" && 
    cp -r ./colors "$datadir" &&
    cp -r ./config "$datadir" &&
    echo "copied files to said directory"
    sudo cp -r ./ascii /etc/fetcsh/
    sudo cp -r ./colors /etc/fetcsh/
    sudo cp -r ./config /etc/fetcsh/
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    echo "copied binary into path"
    config_promt
    echo "fetcsh installed succesfully"
}
config_promt ()
{
    read -p "do you wish to edit relevant config files? [y,n]" confirm
	if [ "$confirm" = "y" ]
		then
		$EDITOR "$datadir/config/package-conf"
		sudo cp -r "$datadir/config/package-conf" "/etc/fetcsh"
	elif [ "$confirm" = "n" ]
		then
		echo "finnished"
	else
		echo "invalid option"
		config_promt
		
    fi
} 

update ()
{
    rm -r "$datadir/ascii" && 
    rm -r "$datadir/colors" &&
    echo "deleted existing fetcsh files in /home"
    sudo chown -R $USER:$USER ./ &&
    sudo rm -r /etc/fetcsh/ascii &&
    sudo rm -r /etc/fetcsh/colors &&
    sudo rm -r /etc/fetcsh/config &&
    echo "deleted existing global fetcsh files"
    sudo rm /usr/local/bin/fetcsh &&
    echo "deleted existing executable"
    cp -r ./ascii "$datadir" &&
    cp -r ./colors "$datadir" &&
    sudo chmod -R 777 fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    sudo cp -r ./ascii /etc/fetcsh/
    sudo cp -r ./colors /etc/fetcsh/
    sudo cp -r ./config /etc/fetcsh/
    echo "copied new files over"
		read -p "Do you wish to update your config files? (this will override existing ones) [y,N]" confirm
			if [ "$confirm" = "y" ]
				then
					config
			else 
				echo "finnishing up"
			fi
    echo "fetcsh updated succesfully"
			
}
help ()
{
    echo "fetcsh install script"
    echo "-i: install fetcsh"
    echo "-u: update fetcsh"
    echo "-h: show help message"
    echo "-U: uninstall fetcsh"
    echo "-c: reconfigure/update config files"
}
uninstall ()
{
	read -p "are you sure you want to uninstall fetcsh? [y,n] " confirm
	if [ "$confirm" = "y" ]
		then
		rm -r $datadir &&
		echo "deleted files in /home"
		sudo rm /usr/local/bin/fetcsh &&
		echo "deleted executable"
		sudo rm -r /etc/fetcsh &&
		echo "deleted global config files"
		echo "fetcsh uninstalled succesfully"
	elif [ "$confirm" = "n" ]
		then
		echo "aborting"
	else 
		echo "invalid option"
		uninstall
	fi
}
config ()
{
rm -r "$datadir/config"
cp -r ./config "$datadir" &&
$EDITOR "$datadir/config/package-conf"
$EDITOR "$datadir/config/layout"
}
echo "
  __      _           _       _           _        _ _           
 / _| ___| |_ ___ ___| |__   (_)_ __  ___| |_ __ _| | | ___ _ __ 
| |_ / _ \ __/ __/ __| '_ \  | | '_ \/ __| __/ _  | | |/ _ \  __|
|  _|  __/ || (__\__ \ | | | | | | | \__ \ || (_| | | |  __/ |   
|_|  \___|\__\___|___/_| |_| |_|_| |_|___/\__\__,_|_|_|\___|_|   
V0.3"
while getopts "uihUc" option; do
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
        c) #config
        config
        exit;;
    esac
done
printf "\033[31m[!!]\033[0m you must pass an option \n"
help
