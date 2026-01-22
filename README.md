# Seql

```bash
░██████╗███████╗░██████╗░██╗░░░░░
██╔════╝██╔════╝██╔═══██╗██║░░░░░
╚█████╗░█████╗░░██║██╗██║██║░░░░░
░╚═══██╗██╔══╝░░╚██████╔╝██║░░░░░
██████╔╝███████╗░╚═██╔═╝░███████╗
╚═════╝░╚══════╝░░░╚═╝░░░╚══════╝
```
# Basic sequences
seql a d           # a b c d
seql aa ad         # aa ab ac ad
seql x z           # x y z

# With increment
seql a g 2         # a c e g
seql aa aj 3       # aa ad ag aj

# From 'a' to specified letter
seql d             # a b c d

# Reverse sequences (if you want that feature)
seql d a           # d c b a




## Example: 
 `ab` --→ number:

First character `a`: ASCII 97 -----→ `97-96` = 1

num = 0 * 26 + 1 = 1

Second character 'b': ASCII 98 -----→ `98-96`  = 2

num = 1 * 26 + 2 = 28

Result: "ab" = 28

# how to install it 

```bash

git clone https://github.com/Mohamedboukerche22/seql.git 
cd seql 
chmod +x install.sh
sudo ./install.sh
```







