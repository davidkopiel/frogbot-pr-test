FROM alpine:latest  
WORKDIR /app
COPY . /app
RUN apk add --no-cache python3 py3-pip ca-certificates build-base && \
    python3 -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir --trusted-host pypi.org --trusted-host pypi.python.org --trusted-host files.pythonhosted.org -r requirements.txt && \
    apk del build-base
ENV PATH="/opt/venv/bin:$PATH"

