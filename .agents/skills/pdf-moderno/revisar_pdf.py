#!/usr/bin/env python3
"""Revisa un PDF y, opcionalmente, exporta cada página como PNG.

Uso:
    python .agents/skills/pdf-moderno/revisar_pdf.py ruta/al/archivo.pdf
    python .agents/skills/pdf-moderno/revisar_pdf.py archivo.pdf --png vista --dpi 110

Requiere pymupdf:  python -m pip install pymupdf
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

try:
    import pymupdf
except ImportError:  # versiones antiguas del paquete
    try:
        import fitz as pymupdf  # type: ignore
    except ImportError:
        print("Falta pymupdf. Instálalo con: python -m pip install pymupdf")
        sys.exit(1)


def main() -> int:
    parser = argparse.ArgumentParser(description="Revisa un PDF página por página.")
    parser.add_argument("pdf", help="Ruta del PDF")
    parser.add_argument("--png", help="Carpeta donde exportar las páginas como PNG")
    parser.add_argument("--dpi", type=int, default=110, help="Resolución de las vistas (por defecto 110)")
    args = parser.parse_args()

    ruta = Path(args.pdf)
    if not ruta.exists():
        print(f"No existe: {ruta}")
        return 1

    doc = pymupdf.open(ruta)
    print(f"Archivo: {ruta}")
    print(f"Páginas: {len(doc)}")

    if len(doc):
        caja = doc[0].rect
        ancho_mm = caja.width * 25.4 / 72
        alto_mm = caja.height * 25.4 / 72
        print(f"Tamaño: {ancho_mm:.1f} x {alto_mm:.1f} mm")

    vacias = []
    print("\nPágina  Caracteres  Palabras")
    print("------  ----------  --------")
    for i, pagina in enumerate(doc, start=1):
        texto = pagina.get_text("text").strip()
        palabras = len(texto.split())
        print(f"{i:>6}  {len(texto):>10}  {palabras:>8}")
        if len(texto) < 40:
            vacias.append(i)

    if vacias:
        print(f"\nAviso: páginas casi vacías: {', '.join(map(str, vacias))}")

    if args.png:
        salida = Path(args.png)
        salida.mkdir(parents=True, exist_ok=True)
        zoom = args.dpi / 72
        for i, pagina in enumerate(doc, start=1):
            pix = pagina.get_pixmap(matrix=pymupdf.Matrix(zoom, zoom), alpha=False)
            destino = salida / f"pagina-{i:02d}.png"
            pix.save(destino)
        print(f"\nVistas exportadas en: {salida}")

    doc.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
