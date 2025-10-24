#!/bin/sh
DOCKER_IMAGE=$1
DOCKER_RUN="docker run --rm -i -v $(pwd):/local -w /local ${DOCKER_IMAGE}"

CMD="cython -3 --embed hello_world.pyx -o hello_world.c && \
    gcc -o hello_world \$(python3-config --cflags) hello_world.c \$(python3-config --ldflags) -lpython3.12 -fPIC && \
    ./hello_world && \
    rm hello_world.c hello_world"
RESULT="$(${DOCKER_RUN} sh -c "${CMD}")"
echo "${RESULT}"
if [ "${RESULT}" = "Hello, world!" ]
then
    echo "PASSED"
else
    echo "FAILED"
    exit 1
fi
