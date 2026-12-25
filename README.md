brickman
========

The ev3dev Brick Manager.

Issues
------

Please report issues or feature requests at https://github.com/ev3dev/ev3dev/issues

Hacking
-------

Get the code:

* Clone of the brickman repo.

        git clone https://github.com/ev3dev/brickman
        cd brickman
        git submodule update --init --recursive

To build for the EV3:

*   Install [Docker]

*   In the source code directory, run the Docker setup script

        ./docker/setup.sh armel

    Output will be saved to the `build-armel` directory.

*   Build the code by running...

        docker exec --tty brickman_armel make install

*   Copy the contents of `build-armel/dist/` to the EV3 and run it.

[Docker]: https://www.docker.com/

To build the desktop test (makes UI development much faster), in a regular terminal,
not in Docker:

*   Install build dependencies:

        sudo apt-add-repository ppa:ev3dev/tools
        sudo apt-get update
        sudo apt-get install devscripts equivs
        sudo mk-build-deps --install debian/control

* Then...

        cmake -P setup.cmake
        make -C build
        make -C build run
