import argparse
import subprocess
import os

parser = argparse.ArgumentParser(description='Engine switcher')

parser.add_argument('-e', '--engine', help='Which engine to use, possible values: sherlock, dolos')
parser.add_argument('-f', '--folder', help='Path to folder with files')

# Parse the arguments
args = parser.parse_args()


def get_files_in_folder(folder_path):
    files = []
    for file in os.listdir(folder_path):
        if os.path.isfile(os.path.join(folder_path, file)):
            files.append(folder_path+"/"+file)
    return files

def run_sherlock(folder_path):
    subprocess.run(
        [os.path.join(os.getcwd(), "backends", "sherlock", "sherlock")]
        + [folder_path]
    )


def run_dolos(folder):
    files = get_files_in_folder(folder)
    subprocess.run(["dolos"] + files)



if args.engine == "sherlock":
    run_sherlock(args.folder)
elif args.engine == "dolos":
    run_dolos(args.folder)
else:
    print("Invalid engine. Please use 'sherlock' or 'dolos'.")
