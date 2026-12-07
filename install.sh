#!/usr/bin/env sh

REMOTE_SCRIPT_URL=https://raw.githubusercontent.com/tock-dev/unfit/refs/heads/main/unfit.py
DOWNLOADER=curl -SsLo unfit.py

if ! command -v curl;then
DOWNLOADER=wget -O unfit.py
if ! command -v wget;then
echo Install cURL or wGet to be able to download the script automatically
exit 1
fi
fi

if $DOWNLOADER $REMOTE_SCRIPT_URL;then
chmod +x unfit.py
mkdir -p $HOME/.local/bin
mv unfit.py $HOME/.local/bin/unfit
echo "export PATH=$HOME/.local/bin:\$PATH" >> $HOME/.$(basename $SHELL)rc
echo "Successfully installed! Restart your shell session or run `source $HOME/.$(basename $SHELL)rc` in current session."
else
echo Something went wrong! Exiting now.
exit 1
fi