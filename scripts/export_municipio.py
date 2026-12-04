#!/usr/bin/env python3
"""Exporta um município do SQLite para JSON consumível pela página estática."""
import argparse
import json
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--municipio', default='CAMPINA GRANDE')
parser.add_argument('--uf', default='PB')
parser.add_argument('--saida', type=Path, default=ROOT / 'data' / 'farmacias-campina-grande.json')
parser.add_argument('--db', type=Path, default=ROOT / 'data' / 'farmacias.db')
args = parser.parse_args()

conn = sqlite3.connect(args.db)
conn.row_factory = sqlite3.Row
rows = conn.execute('''
SELECT id, cnpj, razao_social, endereco, bairro, municipio, uf,
       latitude, longitude, geocodificacao_status, data_base
FROM farmacias
WHERE municipio = ? AND uf = ?
ORDER BY razao_social
''', (args.municipio.upper(), args.uf.upper())).fetchall()
args.saida.parent.mkdir(parents=True, exist_ok=True)
args.saida.write_text(json.dumps([dict(r) for r in rows], ensure_ascii=False, indent=2), encoding='utf-8')
print(f'Exportados {len(rows)} registros para {args.saida}')
