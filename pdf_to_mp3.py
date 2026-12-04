"""
Script para converter um .txt em áudio MP3 usando as vozes neurais da Microsoft
(as mesmas do Microsoft Edge "Ler em voz alta").

Requisitos (rodar uma vez):
    pip install edge-tts

Uso:
    python gerar_audio.py "livro.txt" "livro.mp3"
"""

import asyncio
import sys
import edge_tts

VOZ = "pt-BR-AntonioNeural"  # Microsoft Antônio Online (Natural) - Portuguese (Brazil)
VELOCIDADE = "+0%"  # ex: "-10%" mais devagar, "+15%" mais rápido

async def main(arquivo_txt, arquivo_saida):
    with open(arquivo_txt, encoding="utf-8") as f:
        texto = f.read()

    comunicador = edge_tts.Communicate(texto, VOZ, rate=VELOCIDADE)
    await comunicador.save(arquivo_saida)
    print(f"Pronto: {arquivo_saida}")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Uso: python gerar_audio.py entrada.txt saida.mp3")
        sys.exit(1)
    asyncio.run(main(sys.argv[1], sys.argv[2]))
