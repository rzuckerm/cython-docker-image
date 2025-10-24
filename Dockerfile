FROM python:3.12-alpine
COPY CYTHON_* /tmp/
RUN apk add --no-cache gcc python3-dev musl-dev && \
    pip install cython==$(cat /tmp/CYTHON_VERSION)
