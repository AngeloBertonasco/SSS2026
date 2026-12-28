#Creazione della base python 3.14 su Alpine dell'immagine
FROM python:3.14-alpine

#Selezione della cartella di lavoro nel container
WORKDIR /app

#Copia del file dei requisiti e del codice del backend dell'applicazione nella cartella di lavoro
#Nota: nel file "requirements.txt" è stata aggiunta la riga "fastapi[standard]==0.162.6" per inserire FastAPI tra le risorse da installare
COPY ./Menapace_App/backend/requirements.txt .
COPY ./Menapace_App/backend/main.py .

#Installazione dei requisiti di backend durante la fase di build
RUN pip install -r requirements.txt

#Parametri di default forniti al container all'avvio
ENTRYPOINT ["python", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]