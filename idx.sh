#-----------------------------------------------------------	----------------------------------|
# Written on January 1, 2025 (New Year) or 23/04/2017 E.C by eyuCodeX

# It make simple bash script on file based on indexing number rather than write all filename
#---------------------------------------------------------------------------------------------



COLOR_DIR='\033[0;32m' #Green
COLOR_FILE='\033[0;33m' #Yellow
COLOR_RESET='\033[0m' #Reset


files=("$PWD"/*)

c=0

if [[ -n $1 && -z $2 ]]; then
	echo -e "${COLOR_FILE}${files[$1 - 1]}${COLOR_RESET}"
elif [[ -z $1 && -z $2 ]]; then
	clear -x

	for i in "${files[@]}"; do
		((c++))

		if [[ -d "$i" ]]; then
			echo -e "[$c] ${COLOR_DIR}$(basename "$i")${COLOR_RESET}"
		else
			echo -e "[$c] ${COLOR_FILE}$(basename "$i")${COLOR_RESET}"
		fi
	done
elif [[ -n $1 && -n $2 ]]; then
	target="${files[$1 - 1]}"
	case $2 in
		cd)
			cd $target
			;;
		*)
			"$2" "$target"
			;;
	esac
fi




















