#!/bin/bash
# seql - sequence generator for letters
# same as original one but work with letters 
# github : mohamedboukerche22
# created by mohamed boukerche
#  usage : brute force passwords 
#  how it actualy work :
#  since you know letter has ASCII code  
#  a = 1, b = 2, ..., z = 26
# aa = 27 (like 1×26 + 1) 

hello(){
echo " ░██████╗███████╗░██████╗░██╗░░░░░ "
echo " ██╔════╝██╔════╝██╔═══██╗██║░░░░░ "
echo  " █████╗░█████╗░░██║██╗██║██║░░░░░ "
echo " ░╚═══██╗██╔══╝░░╚██████╔╝██║░░░░░ "
echo " ██████╔╝███████╗░╚═██╔═╝░███████╗" 
echo " ╚═════╝░╚══════╝░░░╚═╝░░░╚══════╝"
 echo " Authour : mohamedboukerche22"
 echo " for more tools check https://github.com/Mohamedboukerche22 "
}

seql() {
    if [[ $# -eq 0 ]] || [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
           hello
        echo "Usage: seql FIRST LAST [INCREMENT]"
        echo "       seql LAST"
        echo "       seql FIRST LAST"
        echo "       seql FIRST INCREMENT LAST"
        echo ""
        echo "Examples:"
        echo "  seql aa ad      # aa ab ac ad"
        echo "  seql a c 2      # a c"
        echo "  seql aa ag 3    # aa ad ag"
        return 0
    fi
    local first="$1"
    local last="$2"
    local increment="${3:-1}"
    if [[ $# -eq 1 ]]; then
        first="a"
        last="$1"
        increment=1
    fi
    if [[ $# -eq 3 ]] && [[ "$2" =~ ^[0-9]+$ ]]; then
        first="$1"
        increment="$2"
        last="$3"
    fi
    letter_to_num() {
        local str="$1"
        local num=0
        local len=${#str}  
        for ((i=0; i<len; i++)); do
            local char="${str:$i:1}"
            local char_num=$(printf "%d" "'$char")
            char_num=$((char_num - 96))  # 'a' is 97 in ASCII
            num=$((num * 26 + char_num))
        done
        echo $num
    }
    num_to_letter() {
        local n="$1"
        local result=""
        
        while [[ $n -gt 0 ]]; do
            local remainder=$(( (n - 1) % 26 + 1 ))
            result="$(printf \\$(printf '%03o' $((remainder + 96))))$result"
            n=$(( (n - remainder) / 26 ))
        done
        echo "$result"
    }
    local first_num=$(letter_to_num "$first")
    local last_num=$(letter_to_num "$last")
    
    for ((i=first_num; i<=last_num; i+=increment)); do
        num_to_letter "$i"
    done
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
           seql "$@"
fi
