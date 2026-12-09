FROM rocker/tidyverse:4.5.1 AS base 

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

FROM rocker/tidyverse:4.5.1

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

COPY --from=base /home/rstudio/project .

ENV RENV_PATHS_CACHE=renv/.cache

COPY Makefile Makefile
COPY ["Final Project 2.Rmd", "Final Project 2.Rmd"]

RUN mkdir -p code
RUN mkdir -p Data
RUN mkdir -p "Data clean"
RUN mkdir -p tables
RUN mkdir -p figures
RUN mkdir -p reports
RUN mkdir -p report

COPY code/ code/
COPY Data/screen_time_mental_health.csv Data/screen_time_mental_health.csv

CMD make && cp -R reports/. report/