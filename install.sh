#!/bin/sh
install ()
{
    mkdir /home/$USER/.fetcsh &&
    cp -r ./ascii /home/$USER/.fetscsh &&
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    echo "fetcsh installed succesfully"
}
update ()
{
    rm -r /home/$USER/.fetcsh/ascii &&
    sudo rm /usr/local/bin/fetch &&
    cp -r ./ascii /home/$USER/fetcsh &&
    chmod 777 ./fetcsh &&
    sudo cp ./fetcsh /usr/local/bin &&
    echo "fetcsh updated succesfully"
}
help ()
{
    echo "fetcsh install script"
    echo "-i: install fetcsh"
    echo "-u: update fetcsh"
    echo "-h: show help message"
while getopts "uih" option; do
    case $option in
        u) #update
        passed_an_option=1
        update;;
        i) #install
        passed_an_option=1
        install;;
        h) #help
        help
        exit;;
       \?) 
        echo "Error: not a valid option"
        help
        exit;;
    esac
done
if [ "passed_an_option" = 0 ]
then
    echo "Error, you must pass an option (-u or -i)"
else
    echo "finnished"
fi

