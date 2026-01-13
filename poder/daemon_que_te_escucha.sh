#!/bin/bash
pip3 install vosk pyaudio 2>/dev/null
python3 -c "from vosk import Model, KaldiRecognizer; import pyaudio, json, os; model=Model(lang=\"es\"); rec=KaldiRecognizer(model,16000); p=pyaudio.PyAudio(); stream=p.open(format=pyaudio.paInt16,channels=1,rate=16000,input=True,frames_per_buffer=8000); stream.start_stream(); print(\"Habla...\"); while True: data=stream.read(4000); if rec.AcceptWaveform(data): cmd=json.loads(rec.Result())[\"text\"]; print(cmd);"
