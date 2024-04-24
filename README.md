# Engine Switcher

## How to run project

The project can be run using the `run_docker.sh` script.
This script builds a docker container if it isn't already built, otherwise it runs the project. It takes two arguments, the engine to be used and the folder that contains the code to be analyzed.

! Docker image still WIP, run locally for now !

For example, to run the image with the Sherlock engine and the folder `example_project`, you can run:

`./run_docker.sh sherlock example_project`

Please note that the Docker image is around 1GB in size due to node.js.

If you want to run the project locally, you have two options, using the `./run_local.sh` script, which works like the `./run_docker.sh` script, or manually though the `main.py`.


If you want to run the project manually, you need to have `python3` and `npm` installed.
With `npm`, you need to install Dolos by running `npm install @dodona/dolos`.
After that, you can run the project with:

`python3 main.py -e sherlock -f example_project`

Currently, the two available engines are Sherlock and Dolos.

