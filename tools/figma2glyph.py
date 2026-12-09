# SPDX-License-Identifier: GPL-2.0-or-later
# Converte ícones do Figma (traço 1.5) em SVG só com preenchimento e um
# único caminho unido, como o makeIconFont.py do VLC espera.
import re, sys
from picosvg.svg import SVG
from picosvg.svg_pathops import union
from picosvg.svg_types import SVGPath

src, dst = sys.argv[1], sys.argv[2]
text = open(src, encoding="utf-8").read()
text = re.sub(r"<metadata>.*?</metadata>", "", text, flags=re.S)
text = text.replace(' xmlns:c2pa="http://c2pa.org/manifest"', "")
# O Figma exporta "traço por dentro" como <mask> + traço com o dobro da
# largura; uma máscara branca de um caminho equivale a um clipPath.
text = re.sub(r"<mask ([^>]*?) fill=\"white\"", r"<clipPath \1", text)
text = text.replace("</mask>", "</clipPath>").replace(' mask="url(', ' clip-path="url(')
pico = SVG.fromstring(text).topicosvg()
shapes = list(pico.shapes())
cmds = union([s.as_cmd_seq() for s in shapes], [s.fill_rule for s in shapes])
sp = SVGPath.from_commands(cmds)
open(dst, "w").write(
    '<svg width="24" height="24" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">'
    f'<path d="{sp.d}"/></svg>\n')
