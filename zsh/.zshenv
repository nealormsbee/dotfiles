startTime=$(date +%s%3N)
. "$HOME/.cargo/env"
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"
finishTime=$(date +%s%3N)
execTime=$((finishTime - startTime))
echo "zshenv startup took ${execTime}ms"
