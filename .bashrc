alias gca='git commit --all'
alias gaa='git add --all'
alias gs='git status'
alias go='git push'
alias get='git pull'
alias gf='git fetch'
alias ho='cd $HOME'
alias rep='cd C:/repo'
alias be='cd C:/repo/cirrus/backend'
alias fe='cd C:/repo/cirrus/frontend'
alias ferl='cd C:/repo/cirrus/frontend && export LOCAL_USER_OVERRIDE=adcb2f1d-2c07-4e34-96c0-5ec8671be8b1 && yarn && yarn dev --local --no-turbo'
alias ferlp='cd C:/repo/cirrus/frontend && export LOCAL_USER_OVERRIDE=cba9afc6-2eea-4d12-95ae-e70958157eca && yarn && yarn dev --local'
alias ferld='cd C:/repo/cirrus/frontend && export LOCAL_USER_OVERRIDE=9e4eef8f-2630-4f14-8d8d-44b65eee7a1c&& yarn && yarn dev --local'
alias ferd='cd C:/repo/cirrus/frontend && yarn && yarn dev'
alias feb='cd C:/repo/cirrus/frontend && yarn && yarn run tsc --noEmit'
alias exp='explorer .'
alias des='cd $HOME/Desktop'
alias down='cd $HOME/Downloads'
alias gbn='git switch -c'
alias gbl='git branch'
alias gba='git branch -a'
alias gbs='git switch'
alias gbsd='git switch dev'
alias gmd='git fetch --all && git merge origin/dev'
alias awsmfa='python $HOME/scripts/refreshMFA.py'
alias rav='docker compose up -d --build -V sql sql_migrations ravendb database_seeder'
alias runbe='docker compose up -d --build -V backend'
alias runfe='docker compose up -d --build frontend'
alias runcirr='docker compose up -d --build -V'
alias dockdown='docker compose down'
alias gtrack='git checkout --track'
alias gbr='git checkout -b'
alias ride='RiderOld.cmd'
alias nclean='find . -iname "bin" -o -iname "obj" | xargs rm -rf'
alias gpr='gh pr create --base dev --web'
alias sam="/c/Program\ Files/Amazon/AWSSAMCLI/bin/sam.cmd"
alias dkl='docker rm --force $(docker ps -l -q)'
alias dkla='docker rm --force $(docker ps -a -q)'
alias gblprune='git fetch -p && for branch in $(git for-each-ref --format '\''%(refname) %(upstream:track)'\'' refs/heads | awk '\''$2 == "[gone]" {sub("refs/heads/", "", $1); print $1}'\''); do git branch -D $branch; done'

function rider(){
	shopt -s nullglob
	if [ -z "$1" ]
	then
		solution_files=( ./*.slnx )
		if [ -z "${solution_files[0]}" ]
		then
			echo "No solution file"
		else
			ride "${solution_files[0]}"
		fi

	else
		ride "$1"
	fi

}

SSH_ENV="$HOME/.ssh/environment"

function run_ssh_env {
  . "${SSH_ENV}" > /dev/null
}

function start_ssh_agent {
  echo "Initializing new SSH agent..."
  ssh-agent | sed 's/^echo/#echo/' > "${SSH_ENV}"
  echo "succeeded"
  chmod 600 "${SSH_ENV}"

  run_ssh_env;

  password= eval $("op item get github-ssh-pass --fields label=password")

  ssh-add ~/.ssh/github_ssh;
}

db() {
    cd "$(git rev-parse --show-toplevel)" || exit

    case "$1" in
        'up')
            docker compose up -d sql sql_migrations ravendb database_seeder "${@:2}"
            ;;

        'clear'|'clean')
            case "$2" in
                'local')
                    local FILTER='name=.*cirrus.*(ravendb|sql).*'
                    ;;

                'test')
                    local FILTER='name=.*net80.*(ravendb|sql).*'
                    ;;

                'all'|'')
                    local FILTER='name=.*(ravendb|sql).*'
                    ;;
            esac

            docker container ls --quiet --filter "$FILTER" \
                | xargs --no-run-if-empty docker container stop \
                && docker system prune --force --volumes
            ;;

        *)
            docker compose "$@"
            ;;
    esac

    cd - > /dev/null || exit
}
