#Creazione della prima base Node basata su Alpine chiamata "build" per la build multi-stage dell'immagine
FROM node:alpine AS build

#Installazione di Git all'interno dell'immagine
RUN apk add git
#Clonazione del branch "develop" del repository contenente le dipendenze dell'applicazione all'interno della cartella "app" del container
RUN git clone https://github.com/mmenapace/SomeBankingApp/tree/develop /app

#Impostazione della directory di lavoro nella cartella relativa al frontend legata alla repository clonata
WORKDIR /app/frontend

#Installazione del node package manager
RUN npm install
#Esecuzione di "build", facente parte delle dipendenze interne alla repository clonata, per la creazione dei file statici per il browser
RUN npm run build

#Creazione della seconda base Nginx su Alpine per la build multi-stage 
FROM nginx:alpine
#Copia dei contenuti della cartella contenente i file statici per il browser nella cartella usata da Nginx per l'elaborazione dei file HTML
COPY --from=build /app/frontend/dist/SomeBankingFrontend/browser /usr/share/nginx/html