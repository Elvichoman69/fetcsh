#!/bin/sh
chmod 777 ./fetcsh
sudo cp ./fetcsh /usr/local/bin/
mkdir /home/$USER/.fetcsh
cp -r ./ascii /home/$USER/.fetcsh

