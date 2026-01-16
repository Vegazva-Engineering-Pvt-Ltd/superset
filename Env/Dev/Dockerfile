# Backend Dockerfile
FROM python:3.10.12

# Define the working directory inside the container
WORKDIR /app

# Copy backend project files
COPY . .

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        pkg-config \
        gcc \
        libldap2-dev \
        libsasl2-dev \
        libssl-dev \
        libmariadb-dev \
        curl \
        zstd && \
        curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
        apt-get install -y nodejs=20.9.0-1nodesource1 && \
        npm install -g npm@10.1.0 && \
        pip install --no-cache-dir -r requirements/development.txt

# Install frontend dependencies
RUN npm install --prefix superset-frontend && \
    npm install -g webpack webpack-cli --prefix superset-frontend
    
EXPOSE 8088
RUN chmod +x /app/Env/Dev/script.sh
RUN npm run build --prefix superset-frontend
CMD sh -c "sh Env/Dev/script.sh && superset run -h 0.0.0.0 -p 8088 --with-threads"
