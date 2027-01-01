#Costruzione della base dell'immagine in nginx su Alpine
FROM nginx:alpine

#Copia della configurazione personalizzata di nginx all'interno della cartella delle configurazioni con sovrascrizione della configurazione "default.conf"
COPY ./sba_nginx.conf /etc/nginx/conf.d/default.conf