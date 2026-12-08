#!/usr/bin/env python3
"""Genera las banderas de las tarjetas de idioma en assets/flags/*.svg.

Uso: python3 scripts/build-flags.py
Windows no dibuja los emojis de banderas de países, así que se usan imágenes propias.
Son versiones sencillas hechas para esta app (sin escudos ni caligrafía).
"""
import math
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "assets" / "flags"
W, H = 60, 40


def svg(label, body):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" role="img" aria-label="{label}">'
            f"<title>{label}</title>{body}</svg>\n")


def bands(colors, vertical=False, weights=None):
    weights = weights or [1] * len(colors)
    total, pos, out = sum(weights), 0, ""
    for color, weight in zip(colors, weights):
        size = (W if vertical else H) * weight / total
        out += (f'<rect x="{pos:.2f}" y="0" width="{size:.2f}" height="{H}" fill="{color}"/>' if vertical
                else f'<rect x="0" y="{pos:.2f}" width="{W}" height="{size:.2f}" fill="{color}"/>')
        pos += size
    return out


def star(cx, cy, r, rotation=-90, fill="#FFDE00"):
    points = []
    for i in range(10):
        radius = r if i % 2 == 0 else r * 0.382
        angle = math.radians(rotation + i * 36)
        points.append(f"{cx + radius * math.cos(angle):.2f},{cy + radius * math.sin(angle):.2f}")
    return f'<polygon points="{" ".join(points)}" fill="{fill}"/>'


def united_kingdom():
    return svg("Reino Unido", f"""
<rect width="{W}" height="{H}" fill="#012169"/>
<path d="M0,0L60,40M60,0L0,40" stroke="#fff" stroke-width="8"/>
<path d="M0,0L60,40M60,0L0,40" stroke="#C8102E" stroke-width="3"/>
<path d="M30,0V40M0,20H60" stroke="#fff" stroke-width="12"/>
<path d="M30,0V40M0,20H60" stroke="#C8102E" stroke-width="7"/>""")


def spain():
    return svg("España", bands(["#AA151B", "#F1BF00", "#AA151B"], weights=[1, 2, 1]))


def brazil():
    return svg("Brasil", f"""
<rect width="{W}" height="{H}" fill="#009C3B"/>
<polygon points="30,4 56,20 30,36 4,20" fill="#FFDF00"/>
<circle cx="30" cy="20" r="9.5" fill="#002776"/>
<path d="M21,18.5Q30,15.5 39,21.5" fill="none" stroke="#fff" stroke-width="2"/>""")


def france():
    return svg("Francia", bands(["#0055A4", "#fff", "#EF4135"], vertical=True))


def italy():
    return svg("Italia", bands(["#009246", "#fff", "#CE2B37"], vertical=True))


def germany():
    return svg("Alemania", bands(["#000", "#DD0000", "#FFCE00"]))


def china():
    little = ""
    for x, y in [(24, 5), (28, 10), (28, 16), (24, 21)]:
        angle = math.degrees(math.atan2(13 - y, 12 - x)) + 180
        little += star(x, y, 2.2, rotation=angle)
    return svg("China", f'<rect width="{W}" height="{H}" fill="#DE2910"/>{star(12, 13, 6.5)}{little}')


def japan():
    return svg("Japón", f'<rect width="{W}" height="{H}" fill="#fff"/><circle cx="30" cy="20" r="12" fill="#BC002D"/>')


def arabic():
    # La bandera de Arabia Saudí lleva caligrafía sagrada: no se reproduce. Se usa una insignia del idioma.
    return svg("Árabe", f"""
<rect width="{W}" height="{H}" fill="#006C35"/>
<text x="30" y="29" text-anchor="middle" font-size="26" font-weight="700" fill="#fff"
  font-family="'Segoe UI','Noto Naskh Arabic','Geeza Pro',Tahoma,sans-serif">ع</text>""")


def india():
    spokes = "".join(
        f'<line x1="30" y1="20" x2="{30 + 5 * math.cos(math.radians(i * 15)):.2f}" y2="{20 + 5 * math.sin(math.radians(i * 15)):.2f}"/>'
        for i in range(24))
    return svg("India", bands(["#FF9933", "#fff", "#138808"]) +
               f'<g stroke="#000080" stroke-width=".5" fill="none"><circle cx="30" cy="20" r="5"/>{spokes}</g>')


FLAGS = {"en": united_kingdom, "es": spain, "pt": brazil, "fr": france, "it": italy, "de": germany,
         "zh": china, "ja": japan, "ar": arabic, "hi": india}

if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for name, build in FLAGS.items():
        content = build()
        (OUT / f"{name}.svg").write_text(content, encoding="utf-8")
        print(f"{name}.svg  {len(content)} bytes")
