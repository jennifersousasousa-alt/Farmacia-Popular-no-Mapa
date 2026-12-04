#!/usr/bin/env python3
"""Importa a planilha do PFPB para data/farmacias.db.

Se o banco já existir, preserva latitude, longitude e status de geocodificação
por CNPJ para não perder o trabalho de enriquecimento da base.
"""
import argparse
import sqlite3
from pathlib import Path
from openpyxl import load_workbook

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_XLSX = ROOT / 'data' / 'FarmaciasparticipantesdoPFPB-02.10.2026.xlsx'
DEFAULT_DB = ROOT / 'data' / 'farmacias.db'

parser = argparse.ArgumentParser()
parser.add_argument('--xlsx', type=Path, default=DEFAULT_XLSX)
parser.add_argument('--db', type=Path, default=DEFAULT_DB)
args = parser.parse_args()
args.db.parent.mkdir(parents=True, exist_ok=True)

old = {}
if args.db.exists():
    old_conn = sqlite3.connect(args.db)
    try:
        for row in old_conn.execute('SELECT cnpj, latitude, longitude, geocodificacao_status FROM farmacias'):
            old[row[0]] = row[1:]
    except sqlite3.OperationalError:
        pass
    old_conn.close()

conn = sqlite3.connect(args.db)
conn.executescript('''
DROP TABLE IF EXISTS farmacias;
CREATE TABLE farmacias (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cnpj TEXT NOT NULL UNIQUE,
  razao_social TEXT NOT NULL,
  endereco TEXT NOT NULL,
  bairro TEXT,
  municipio TEXT NOT NULL,
  uf TEXT NOT NULL,
  latitude REAL,
  longitude REAL,
  geocodificacao_status TEXT NOT NULL DEFAULT 'pendente',
  data_base TEXT NOT NULL DEFAULT '2026-10-02'
);
CREATE INDEX idx_farmacias_municipio_uf ON farmacias(municipio, uf);
CREATE INDEX idx_farmacias_uf ON farmacias(uf);
''')

wb = load_workbook(args.xlsx, read_only=True, data_only=True)
ws = wb.active
rows = []
for cnpj, razao, endereco, bairro, municipio, uf in ws.iter_rows(min_row=5, values_only=True):
    cnpj = str(cnpj).strip()
    geo = old.get(cnpj, (None, None, 'pendente'))
    rows.append((cnpj, str(razao).strip(), str(endereco).strip(),
                 str(bairro).strip() if bairro else None, str(municipio).strip(),
                 str(uf).strip(), geo[0], geo[1], geo[2], '2026-10-02'))

conn.executemany('''
INSERT INTO farmacias
(cnpj, razao_social, endereco, bairro, municipio, uf, latitude, longitude,
 geocodificacao_status, data_base)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
''', rows)
conn.commit()
print(f'Importados {len(rows)} registros para {args.db}')
print('Coordenadas preservadas:', sum(1 for r in rows if r[6] is not None and r[7] is not None))
conn.close()
