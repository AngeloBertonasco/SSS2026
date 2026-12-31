#Creazione della base python 3.14 su Alpine dell'immagine
FROM python:3.14-alpine

#Definizione della cartella di lavoro
WORKDIR /app

#Installazione di Git nella cartella dell'app
RUN apk add --no-cache git 

#Clonazione della cartella con i file relativi all'applicazione dal branch "develop" della repository su Github alla cartella dell'app nel container
RUN git clone https://github.com/mmenapace/SomeBankingApp/tree/develop /app

#Reimpostazione della cartella di lavoro
WORKDIR /app/backend

#Configurazione delle porte dalle quali eventuali richieste possono ricevere risposta dal backend, modificando il file main.py ottenuto dalla repository clonata
RUN sed -i 's#"http://localhost:4200"#"*"#g' main.py 

#Installazione dei requisiti di backend durante la fase di build
RUN pip install -r requirements.txt

#Parametri di default forniti al container all'avvio
ENTRYPOINT ["python", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]