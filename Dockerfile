# Use an official R runtime as a parent image
FROM rocker/rstudio:latest

# Copy the current directory contents into the container at /app
COPY . /home/rstudio

# Set the working directory
WORKDIR /home/rstudio

# Install any needed packages specified in renv.lock
RUN Rscript -e "install.packages('renv'); renv::restore()"

# Expose the port RStudio will run on
EXPOSE 8585

# Define environment variable
ENV NAME neural_bases_of_empathy
