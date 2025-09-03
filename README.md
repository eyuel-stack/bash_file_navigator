# Index-Based File Selector (Bash Script)
---
This is a simple **Bash script** for quickly selecting files and directories by index, making it easier to work with long filenames, spaces, and special characters. It's fully local and requires no external dependencies. 💻

## Features
* **Lists** all files and directories in the current folder with index numbers.
* Uses **color-coding** to distinguish between directories and files.
* Can **print file paths**, **`cd` into directories**, or **run commands** on selected files.
* **Safe** to use with filenames containing spaces and special characters.
* **Fully local**—no external dependencies or virtual environments are needed.

---
## Usage
To use the script, you'll need to know a few simple commands. Let's assume the script is named `idx`.

* **List all files** in the current folder:
    ```bash
    ./idx
    ```

* **Print a specific file's path** by its index:
    ```bash
    ./idx <index>
    ```
    For example: `./idx 3`

* **Change directory** to a folder by its index:
    ```bash
    . ./idx <index> cd
    ```
    For example: `. ./idx 2 cd`

* **Run a command** on a file by its index:
    ```bash
    ./idx <index> <command>
    ```
    For example: `./idx 5 cat`

---
## Example Workflow
Let's see how this works in a practical scenario.

1.  **Run the script to list all files**:
    ```bash
    ./idx
    ```
    **Output**:
    ```
    [1] Documents
    [2] Videos
    [3] My super long file name !@#$%^&*().txt
    ```

2.  **Print the path of the long filename**:
    ```bash
    ./idx 3
    ```

3.  **Open the file using `cat`**:
    ```bash
    ./idx 3 cat
    ```
---
## Installation (Linux / Termux)
To install the script globally so you can use it from any directory, follow these steps.

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/eyuel-stack/bash_file_navigator.git
    cd bash_file_navigator
    ```

2.  **Copy the script** to a global location and make it executable.

    * **Linux**:
        ```bash
        sudo cp bash_file_navigator/idx.sh /usr/bin/idx
        sudo chmod +x /usr/bin/idx
        ```

    * **Termux**:
        ```bash
        cp bash_file_navigator/idx.sh $PREFIX/bin/idx
        chmod +x $PREFIX/bin/idx
        ```

3.  **Run the script from anywhere** after installation by simply typing:
    ```bash
    idx
    ```
---
## Special Note for **cd** command
Because cd is a shell builtin, changing directories only works in the current shell.
To change into a folder using the script, you must source it:
```
. idx <index> cd
```
### input **.** in frist

Example:
```
. idx 4 cd   (works)
```
but 
```
idx 4 cd    (nothing)
```

## Notes
* Ensure the script has **executable permissions** (`chmod +x`).
* On **Termux**, `$PREFIX/bin` is the correct location for global commands.
* The script will work in **any directory** after installation.
