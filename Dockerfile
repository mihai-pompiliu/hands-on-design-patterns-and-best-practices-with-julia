# Dockerfile to run the Julia demo
FROM julia:1.11

# set working dir
WORKDIR /app

# copy project files
COPY . /app

# default command runs the demo script
CMD ["julia", "Chapter02/abstract_types.jl"]
