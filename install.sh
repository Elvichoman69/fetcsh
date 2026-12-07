#!/bin/sh
if [ "$(whoami)" = "root" ]
	then
		datadir="/root/.fetcsh"
	else
		datadir="/home/$USER/.fetcsh"
fi
editor_set ()
{
	if [ -n "$EDITOR"  ]
	then
		read -p "will use $EDITOR, does this look good? [y,N]" confirm
		[ "$confirm" = "y" ] || editor_select
	else
		editor_select
	fi
}
editor_select ()
{
	 read -p "type in your text editor: " EDITOR
}

install ()
{
		sudo chown -R $USER:$USER ./
		sudo chmod -R 777 ./
    cp -r ./fetcsh_data "$datadir"
    echo "copied files to directory in users home"
    sudo cp -r ./fetcsh_data /etc/fetcsh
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
		editor_set
		cd "$datadir/config"
		$EDITOR "./package-conf"
		sudo cp -r "./package-conf" "/etc/fetcsh"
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
    cp -r ./fetcsh_data/ascii "$datadir" &&
    cp -r ./fetcsh_data/colors "$datadir" &&
    sudo chmod -R 777 fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    sudo cp -r ./fetcsh_data /etc/fetcsh &&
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
editor_set
echo "$datadir"
rm -r "$datadir/config"
cp -r ./fetcsh_data/config "$datadir" &&
$EDITOR "$datadir/config/package-conf" &&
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
