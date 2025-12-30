#! /usr/bin/env bash

function install {
    stow . --target="$HOME/.config/" --ignore=".stowrc" --ignore="DS_Store" --ignore="zsh" --ignore="setup.sh" --ignore="README.md"
    stow zsh
}

function uninstall {
    stow -D . --target="$HOME/.config/" --ignore=".stowrc" --ignore="DS_Store" --ignore="zsh" --ignore="setup.sh" --ignore="README.md"
    stow -D zsh
}

# If no arguments are provided, install by default
if [ $# -eq 0 ]; then
    install
else
    case $1 in
        install)
            install
            ;;
        uninstall)
            uninstall
            ;;
        *)
            echo "Usage: $0 {install|uninstall}"
            exit 1
            ;;
    esac
fi