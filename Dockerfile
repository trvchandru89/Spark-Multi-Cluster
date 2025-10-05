FROM apache/spark:latest

USER root


# Install Python, pip, and all required Python libraries
RUN apt-get update && \
    apt-get install -y python3 python3-pip && \
    rm -rf /var/lib/apt/lists/*

# Copy requirements.txt and install dependencies
COPY requirements.txt .
RUN pip3 install --no-cache-dir --upgrade pip && \
    pip3 install --no-cache-dir jupyterlab ipykernel pyspark && \
    pip3 install --no-cache-dir -r requirements.txt

# Set default user back to root for Jupyter
USER root


# Ensure logs directory exists
RUN mkdir -p /opt/spark/logs

# Set working directory
WORKDIR /opt/spark/work-dir

EXPOSE 8888
