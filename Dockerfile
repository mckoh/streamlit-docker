# app/Dockerfile

# define which base image to use to build your streamlit app image
# you can update this line depending on your project
# you can find all available python images here: https://hub.docker.com/_/python
FROM python:3.14-slim

# defines which working directory to use for your container
WORKDIR /app

# update the docker container's apt-references
RUN apt-get update && apt-get clean

# installs core compilers and tools needed to compile software
RUN apt-get install -y build-essential

# copy the content of the git repos to your working directory
# "." stands for the current folder
# "/app" is the working directory you specified earlier
COPY . /app

# install all required python libraries
RUN pip3 install -r requirements.txt

# make port 8501 (streamlit) available on the container interface
# if you change this port to any other port, also change the upcoming
# lines in this script accordingly
EXPOSE 8501

# check if streamlit is running successfully
HEALTHCHECK CMD curl --fail http://localhost:8501/_stcore/health

# run streamlit app as the containers primary process
ENTRYPOINT ["streamlit", "run", "streamlit_app.py", "--server.port=8501", "--server.address=0.0.0.0"]