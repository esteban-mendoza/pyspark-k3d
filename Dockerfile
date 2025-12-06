FROM spark:4.0.1-java21-python3

# Set working directory
WORKDIR /opt/spark/work-dir

# Copy application files
COPY main.py .