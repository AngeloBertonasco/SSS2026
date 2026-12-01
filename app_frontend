#Creazione della prima base in Node per la build multi-stage
FROM node AS build

#Selezione della cartella di lavora all'interno del container
WORKDIR /app

#Copia della cartella contenente i file del frontend dentro la cartella di lavoro
COPY ./Menapace_App/frontend/ .

#Installazione del Node Package Manager in fase di build del container
RUN npm i

#Build del file "ng" associato al web server "nginx" durante la fase di build del container
RUN ./node_modules/.bin/ng build

#Creazione della seconda base in Nginx su Alpine per la build multi-stage
FROM nginx:alpine

#Copia del file HTML "browser" relativo al frontend dell'applicazione nella cartella associata ai file HTML che il web server deve servire
COPY --from=build /app/dist/SomeBankingFrontend/browser /usr/share/nginx/html