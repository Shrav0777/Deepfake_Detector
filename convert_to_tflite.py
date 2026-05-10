# Convert to TFLite
converter = tf.lite.TFLiteConverter.from_saved_model("deepfake_detector.h5")
tflite_model = converter.convert()

# Save the TFLite model
with open("deepfake_detector.tflite", "wb") as f:
    f.write(tflite_model)
