import os
import time

padre = os.getpid()
hijo = os.fork()

if hijo == 0:
    os._exit(0)  # El hijo termina enseguida.

print(f"Padre: {padre}   Hijo (zombi): {hijo}")
time.sleep(60)  # El padre sigue vivo sin llamar a wait().
