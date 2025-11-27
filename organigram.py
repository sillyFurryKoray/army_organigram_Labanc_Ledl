#!/usr/bin/env python3
"""
Generiert aus einer SQLite-Datenbank ein US‑Army‑Organigramm als PNG und SVG.

Linux-kompatibel. Benötigt:
- graphviz (Systempaket)
- pip install graphviz

Ausführen:
    python3 organigram.py
"""

import sqlite3
from graphviz import Digraph

DB_PATH = "army_org.db"
OUTPUT = "army_organigram"


def load_units():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()
    cur.execute("SELECT id, name, position, parent_id FROM units")
    rows = cur.fetchall()
    conn.close()
    return rows


def build_graph(rows):
    # Gemeinsamer Digraph für SVG und PNG
    dot = Digraph(format="png")  # Wir rendern zuerst PNG, SVG kann später erzeugt werden
    dot.attr(rankdir="TB", node_shape="box", fontsize="10", fontname="Arial",
             ranksep="0.8", nodesep="0.5", splines="ortho")

    for uid, name, pos, parent in rows:
        label = f"{name}\n{pos or ''}"
        dot.node(str(uid), label)

    for uid, name, pos, parent in rows:
        if parent is not None:
            dot.edge(str(parent), str(uid))

    # PNG erzeugen
    dot.format = "png"
    dot.render(OUTPUT, cleanup=True)

    # SVG erzeugen
    dot.format = "svg"
    dot.render(OUTPUT, cleanup=True)


if __name__ == "__main__":
    units = load_units()
    if not units:
        print("Fehler: Datenbank leer oder nicht vorhanden.")
    else:
        build_graph(units)
        print("SVG und PNG erstellt.")