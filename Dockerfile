FROM rocker/shiny
RUN mkdir /home/shiny-app

## Install System dependencies (Install VIm as an example)
RUN apt-get update && apt-get install -y \
   vim \ 
   && rm -rf /var/lib/apt/lists/*

# Install R dependencies
#RUN R -e "install.packages(c('package_1', 'package_2...'))"

COPY app_src/ /home/shiny-app/
WORKDIR /home/shiny-app
EXPOSE 9870
CMD Rscript /home/shiny-app/app.R


EXPOSE 9870
CMD ["R", "-e", "shiny::runApp('/home/shiny-app', host='0.0.0.0', port=9870)"]