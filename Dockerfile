# Use Python 3.9 slim image
FROM python:3.9-slim

# Set working directory inside container
WORKDIR /app

# Copy training script into container
COPY scripts/train.py ./train.py

# Copy sample data (optional)
COPY /tmp/data.csv /tmp/data.csv

# Install dependencies
RUN pip install pandas scikit-learn joblib

# Run training script by default
CMD ["python", "train.py"]
