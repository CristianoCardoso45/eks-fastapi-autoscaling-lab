import asyncio
import aiohttp
import time
import os

API_URL = os.getenv("FASTAPI_URL", "http://<LOAD_BALANCER_DNS>/compute")

CONCURRENT_REQUESTS = 50

INTERVAL = 2

async def call_api(session, n: int = 5000000):
    """Chama o endpoint /compute da FastAPI."""
    try:
        async with session.get(f"{API_URL}?n={n}") as resp:
            result = await resp.json()
            print(f"Status: {resp.status}, Result length: {len(str(result))}")
    except Exception as e:
        print(f"Erro: {e}")

async def main():
    async with aiohttp.ClientSession() as session:
        while True:
            tasks = [call_api(session) for _ in range(CONCURRENT_REQUESTS)]
            await asyncio.gather(*tasks)
            time.sleep(INTERVAL)

if __name__ == "__main__":
    print("Iniciando teste de carga assíncrono na API FastAPI...")
    asyncio.run(main())
