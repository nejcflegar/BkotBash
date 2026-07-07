#/usr/bin/bash

cd ~/.local/BkotBash

if [[ -z $1 ]]; then
    nvim .
    exit 0
fi

if [[ $1 == "-l" ]]; then
    ls -A
    exit 0
fi

if [[ -z $2 && -f $1 ]]; then
    nvim $1
    exit 0
fi

if [[ -z $2 && ! -f $1 ]]; then
    touch $1
    chmod u+x $1
    echo "#/usr/bin/bash" >> $1
    nvim $1
    exit 0
fi

if [[ -n $2 && $1 == "-r" ]]; then
    if [[ -f $2 ]]; then
        rm $2
    else
        echo "File [$2] does not exist."
    fi
    exit 0
fi
