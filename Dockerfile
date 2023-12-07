# Use an RStudio image with the specific R version
FROM rocker/rstudio:4.3.0

# install necessary libraries
RUN apt-get update && apt-get install -y \
    # necessary for gmp package
    libgmp3-dev \
    # necessary for Rmpfr package
    libmpfr-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy the current directory contents into the container at /app
COPY . /home/rstudio

# Set the working directory
WORKDIR /home/rstudio

# install remotes
RUN R -e "install.packages('remotes',dependencies=TRUE, version = '2.4.2', upgrade = FALSE, repos='http://cran.rstudio.com/')"

# set renv version
ENV RENV_VERSION 1.0.3

# Install renv
RUN Rscript -e "remotes::install_github('rstudio/renv@${RENV_VERSION}')"

# Install any needed packages specified in renv.lock
RUN Rscript -e "install.packages('renv'); renv::restore()"

# Expose the port RStudio will run on
EXPOSE 8585

# Define environment variable
ENV NAME neural_bases_of_empathy
