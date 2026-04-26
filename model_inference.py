import numpy as np
import pandas as pd
from tensorflow import keras
import joblib

# Load model
model = keras.models.load_model("lstm_model.h5", compile=False)

# Load scaler
scaler = joblib.load("scaler.save")

# Read logs
cpu_values = []

with open("system.log", "r") as f:
    lines = f.readlines()[-20:]
    for line in lines:
        if "CPU=" in line:
            val = float(line.split("CPU=")[1].split()[0])
            cpu_values.append(val)

cpu_values = np.array(cpu_values).reshape(-1,1)

# Scale
cpu_scaled = scaler.transform(cpu_values)

# Create sequences
X = []
for i in range(10, len(cpu_scaled)):
    X.append(cpu_scaled[i-10:i])

X = np.array(X)

# Predict
y_pred = model.predict(X)
y_real = scaler.inverse_transform(y_pred)

latest = y_real[-1][0]

threshold = np.mean(y_real) + 2*np.std(y_real)

# Decision
if latest > threshold:
    print("scale")
elif latest < 0.01:
    print("restart")
else:
    print("ignore")
