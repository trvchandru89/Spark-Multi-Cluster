# Spark Cluster with JupyterLab using Docker Compose

This project sets up an Apache Spark cluster with multiple worker nodes and JupyterLab for interactive data analysis, all managed via Docker Compose.

## Features
- Spark Master and multiple Spark Worker nodes
- JupyterLab for running PySpark notebooks
- Spark History Server for job monitoring
- Persistent volumes for data, logs, and apps
- Easy scaling of worker nodes

## Getting Started

### Prerequisites
- Docker
- Docker Compose

### Build and Start the Cluster

1. **Build and start all services:**
   ```powershell
   docker compose up -d --build
   ```

2. **Scale Spark workers (e.g., 4 workers):**
   ```powershell
   docker compose up -d --scale spark-worker=4
   ```

3. **Stop the cluster:**
   ```powershell
   docker compose down
   ```

### Accessing Services
- **Spark Master UI:** [http://localhost:8080](http://localhost:8080)
- **JupyterLab:** [http://localhost:8888](http://localhost:8888)
- **Spark History Server:** [http://localhost:18080](http://localhost:18080)
- **Spark Application UI (when running jobs):** [http://localhost:4040](http://localhost:4040)

### Notebooks
- Place your Jupyter notebooks in the `notebooks/` directory. They will be available in JupyterLab inside the container.

### Data Persistence
- Data, logs, and apps are persisted using Docker volumes:
  - `spark-data`
  - `spark-logs`
  - `spark-apps`

### Customization
- Adjust Spark and Jupyter settings in the `docker-compose.yml` as needed.
- To change the number of worker nodes, use the `--scale` flag as shown above.

## Troubleshooting
- If you get a port conflict error, ensure ports 4040, 7077, 8080, 8888, and 18080 are free.
- For file overwrite errors in Spark, use `.mode("overwrite")` when writing output.

## License
MIT License
