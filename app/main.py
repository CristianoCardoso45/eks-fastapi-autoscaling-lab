from fastapi import FastAPI
import math

app = FastAPI(title="FastAPI Autoscaling Lab")

@app.get("/compute")
def compute(n: int = 5_000_000):
    """
    Endpoint que realiza um cálculo pesado para gerar carga na CPU.
    - n: número de iterações (padrão: 5.000.000)
    """
    result = sum(math.sqrt(i) for i in range(n))
    return {"result": result}

@app.get("/health")
def health_check():
    """
    Health check simples que retorna status 200 OK
    """
    return {"status": "OK"}