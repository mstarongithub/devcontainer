#!/usr/bin/env fish

function checkCommandCargo
    if command -q $argv[1]
        return
    end

    echo "Command $argv[1] not found, do you want to install it now? (<Y/n>)"
    read -f response
    if not contains $response y Y
        return
    end

    cargo install $argv[2]
end

if set -q XDG_DATA_HOME
    set basepath $XDG_DATA_HOME/devcontainers
else
    set basepath $HOME/.local/share/devcontainers
end

if test -e $basepath/deps-checked
    exit 0
end

checkCommandCargo tldr tealdeer
checkCommandCargo zoxide zoxide

touch $basepath/deps-checked
