#/usr/bin/bash

cd ~/Work/CkotC

if [[ -z $1 ]]; then
    nvim .
    exit 0
fi

if [[ $1 == "-l" ]]; then
    ls
    exit 0
fi

if [[ -f $1 ]]; then
    nvim $1
    exit 0
fi

if [[ -f $2 && $1 == "-r" ]]; then
    rm $2
    exit 0
fi


touch $1
echo "#include <stdio.h>" >> $1
echo >> $1
echo "int main(){" >> $1
echo "    return 0;" >> $1
echo "}" >> $1

nvim $1
