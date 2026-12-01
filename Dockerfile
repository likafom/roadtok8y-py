FROM python:3.11.4

WORKDIR /app

COPY ./src/ /app/
COPY ./conf/entrypoint.sh /app/entrypoint.sh

RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && chmod +x /app/entrypoint.sh

# Run os-level updates
RUN apt-get update && \
apt-get install -y python3-venv python3-dev python3-pip
# Install redis-tools
RUN apt-get install -y redis-tools

EXPOSE 8080

CMD ["./entrypoint.sh"]