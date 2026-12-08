#!/usr/bin/env python3
"""Genera las escenas animadas de cada tema en assets/scenes/*.svg.

Uso: python3 scripts/build-scenes.py
Todas comparten los mismos personajes y animaciones para mantener un estilo único.
"""
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "assets" / "scenes"
MASCOT_OUT = OUT.parent / "mascot"
W, H, GROUND = 380, 220, 196

STYLE = """
.bob{animation:bob 1.8s ease-in-out infinite}
.bob2{animation:bob 1.8s ease-in-out -.9s infinite}
.arm{transform-box:fill-box;transform-origin:50% 100%}
.wave{animation:wave .9s ease-in-out infinite}
.wave2{animation:wave2 .9s ease-in-out -.3s infinite}
.blink{transform-box:fill-box;transform-origin:center;animation:blink 3.6s infinite}
.pop{transform-box:fill-box;transform-origin:50% 100%;animation:pop 3.4s ease-in-out infinite}
.pop2{transform-box:fill-box;transform-origin:50% 100%;animation:pop 3.4s ease-in-out -1.7s infinite}
.float{animation:float 3s ease-in-out infinite}
.float2{animation:float 3s ease-in-out -1.5s infinite}
.spin{transform-box:fill-box;transform-origin:center;animation:spin 14s linear infinite}
.wheel{transform-box:fill-box;transform-origin:center;animation:spin 1.2s linear infinite}
.drift{animation:drift 9s linear infinite alternate}
.pulse{transform-box:fill-box;transform-origin:center;animation:pulse 1.2s ease-in-out infinite}
.tick{transform-box:fill-box;transform-origin:50% 100%;animation:spin 6s linear infinite}
.twinkle{animation:twinkle 1.8s ease-in-out infinite}
.twinkle2{animation:twinkle 1.8s ease-in-out -.9s infinite}
.smoke{animation:smoke 3s ease-out infinite}
.smoke2{animation:smoke 3s ease-out -1.5s infinite}
.drive{animation:drive 6s ease-in-out infinite}
.ring{transform-box:fill-box;transform-origin:center;animation:ring 1.4s ease-in-out infinite}
.type{animation:type .5s steps(2) infinite}
@keyframes bob{50%{transform:translateY(-4px)}}
@keyframes wave{0%,100%{transform:rotate(20deg)}50%{transform:rotate(52deg)}}
@keyframes wave2{0%,100%{transform:rotate(-20deg)}50%{transform:rotate(-52deg)}}
@keyframes blink{0%,92%,100%{transform:scaleY(1)}96%{transform:scaleY(.1)}}
@keyframes pop{0%,8%{transform:scale(0);opacity:0}16%,62%{transform:scale(1);opacity:1}72%,100%{transform:scale(0);opacity:0}}
@keyframes float{50%{transform:translateY(-7px)}}
@keyframes spin{to{transform:rotate(360deg)}}
@keyframes drift{to{transform:translateX(26px)}}
@keyframes pulse{50%{transform:scale(1.22)}}
@keyframes twinkle{50%{opacity:.25}}
@keyframes smoke{0%{transform:translate(0,0) scale(.6);opacity:.9}100%{transform:translate(10px,-34px) scale(1.4);opacity:0}}
@keyframes drive{0%{transform:translateX(-150px)}45%,60%{transform:translateX(0)}100%{transform:translateX(330px)}}
@keyframes ring{0%,60%,100%{transform:rotate(0)}10%,30%,50%{transform:rotate(-12deg)}20%,40%{transform:rotate(12deg)}}
@keyframes type{50%{transform:translateY(2px)}}
@media (prefers-reduced-motion:reduce){*{animation:none!important}}
"""

SKIN = {"light": "#f2b98f", "tan": "#d99a6c", "brown": "#8d5a3b", "pale": "#ffd9b8"}
SHIRT = {"grape": ("#a560e8", "#8a46cc"), "orange": ("#ff9600", "#e08600"), "blue": ("#1cb0f6", "#1899d6"),
         "coral": ("#ff5c5c", "#e04444"), "green": ("#58cc02", "#58a700"), "rose": ("#f0569b", "#d43f83")}


SMILE = '<path d="M-10,-111q10,10 20,0" fill="#fff" stroke="#2b2b2b" stroke-width="3" stroke-linejoin="round"/>'
GRIN = '<path d="M-12,-112q12,20 24,0z" fill="#fff" stroke="#2b2b2b" stroke-width="3" stroke-linejoin="round"/>'


def hair(style, color):
    cap = f'<path d="M-33,-122a33,34 0 0 1 66,0c-10,-13-22,-17-33,-17s-23,4-33,17z" fill="{color}"/>'
    if style == "bun":
        return f'<circle cx="0" cy="-160" r="13" fill="{color}"/>' + cap
    if style == "long":
        return (f'<rect x="-36" y="-130" width="13" height="44" rx="6" fill="{color}"/>'
                f'<rect x="23" y="-130" width="13" height="44" rx="6" fill="{color}"/>' + cap)
    if style == "curly":
        return "".join(f'<circle cx="{x}" cy="{y}" r="12" fill="{color}"/>'
                       for x, y in [(-24, -140), (-8, -152), (10, -152), (25, -140), (-31, -124), (31, -124)])
    return cap


def person(x, shirt="grape", skin="light", hair_style="short", hair_color="#4b2e1e", pants="#3c2f7a",
           wave=None, scale=1.0, bob="bob", y=GROUND, holding="", mouth=None):
    """wave: 'left', 'right', 'both' o None. mouth: SVG que sustituye a la sonrisa. holding: SVG extra dibujado delante del cuerpo."""
    main, dark = SHIRT[shirt]
    tone = SKIN[skin]
    left = f'<rect x="-38" y="-86" width="14" height="46" rx="7" fill="{dark}"/>'
    right = f'<rect x="24" y="-86" width="14" height="46" rx="7" fill="{dark}"/>'
    if wave in ("right", "both"):
        right = (f'<g class="arm wave"><rect x="24" y="-136" width="14" height="58" rx="7" fill="{main}"/>'
                 f'<circle cx="31" cy="-138" r="10" fill="{tone}"/></g>')
    if wave in ("left", "both"):
        left = (f'<g class="arm wave2"><rect x="-38" y="-136" width="14" height="58" rx="7" fill="{main}"/>'
                f'<circle cx="-31" cy="-138" r="10" fill="{tone}"/></g>')
    return f"""
<g transform="translate({x},{y}) scale({scale})"><g class="{bob}">
  <ellipse cx="0" cy="2" rx="34" ry="6" fill="#000" opacity=".12"/>
  <rect x="-15" y="-34" width="12" height="34" rx="6" fill="{pants}"/>
  <rect x="3" y="-34" width="12" height="34" rx="6" fill="{pants}"/>
  {left}{right}
  <rect x="-29" y="-94" width="58" height="72" rx="22" fill="{main}"/>
  <circle cx="0" cy="-124" r="32" fill="{tone}"/>
  {hair(hair_style, hair_color)}
  <g class="blink"><circle cx="-11" cy="-122" r="4" fill="#2b2b2b"/><circle cx="11" cy="-122" r="4" fill="#2b2b2b"/></g>
  <circle cx="-20" cy="-111" r="5" fill="#ff7a7a" opacity=".55"/><circle cx="20" cy="-111" r="5" fill="#ff7a7a" opacity=".55"/>
  {mouth or SMILE}
  {holding}
</g></g>"""


def bubble(x, y, text, color, cls="pop", w=92):
    return f"""
<g class="{cls}"><path d="M{x},{y}h{w}a12,12 0 0 1 12,12v20a12,12 0 0 1-12,12h-{w // 2 - 6}l-8,12-4,-12h-{w - w // 2 - 6}a12,12 0 0 1-12,-12v-20a12,12 0 0 1 12,-12z" fill="#fff" stroke="#e5e5e5" stroke-width="2"/>
<text x="{x + w / 2}" y="{y + 30}" text-anchor="middle" font-size="20" font-weight="800" fill="{color}" font-family="ui-rounded,system-ui,sans-serif">{text}</text></g>"""


def sun(x=336, y=34):
    rays = " ".join(f"M{x + dx * 26},{y + dy * 26}L{x + dx * 34},{y + dy * 34}"
                    for dx, dy in [(1, 0), (-1, 0), (0, 1), (0, -1), (.7, .7), (-.7, .7), (.7, -.7), (-.7, -.7)])
    return (f'<g class="spin"><circle cx="{x}" cy="{y}" r="19" fill="#ffc800"/>'
            f'<path d="{rays}" stroke="#ffc800" stroke-width="5" stroke-linecap="round"/></g>')


def cloud(x, y, cls="drift"):
    return (f'<g class="{cls}" fill="#fff"><ellipse cx="{x}" cy="{y}" rx="30" ry="12"/>'
            f'<ellipse cx="{x + 22}" cy="{y - 8}" rx="19" ry="12"/></g>')


def backdrop(sky="#ddf4ff", grass=True):
    out = f'<rect width="{W}" height="{H}" fill="{sky}"/>'
    if grass:
        out += (f'<path d="M0,{GROUND - 16}Q190,{GROUND - 40} 380,{GROUND - 16}V{H}H0Z" fill="#58cc02"/>'
                f'<path d="M0,{GROUND + 2}Q190,{GROUND - 18} 380,{GROUND + 2}V{H}H0Z" fill="#58a700"/>')
    return out


def heart(x, y, s=1, cls="pulse"):
    return (f'<g transform="translate({x},{y}) scale({s})"><path class="{cls}" d="M0,10C-18,-4-12,-20 0,-10C12,-20 18,-4 0,10z" '
            f'fill="#ff5c5c"/></g>')


def house(x, y, wall="#fff", roof="#ff5c5c", smoke=True):
    s = ""
    if smoke:
        s = (f'<circle class="smoke" cx="{x + 62}" cy="{y - 92}" r="8" fill="#fff"/>'
             f'<circle class="smoke2" cx="{x + 62}" cy="{y - 92}" r="8" fill="#fff"/>')
    return f"""{s}
<rect x="{x + 54}" y="{y - 92}" width="16" height="30" fill="#b34a4a"/>
<rect x="{x}" y="{y - 62}" width="100" height="62" rx="6" fill="{wall}" stroke="#e5e5e5" stroke-width="2"/>
<path d="M{x - 12},{y - 58}L{x + 50},{y - 104}L{x + 112},{y - 58}Z" fill="{roof}" stroke="#e04444" stroke-width="2" stroke-linejoin="round"/>
<rect x="{x + 40}" y="{y - 36}" width="22" height="36" rx="4" fill="#a560e8"/><circle cx="{x + 57}" cy="{y - 18}" r="2.5" fill="#ffc800"/>
<rect x="{x + 10}" y="{y - 46}" width="22" height="20" rx="3" fill="#ffe066" class="twinkle"/>
<rect x="{x + 70}" y="{y - 46}" width="22" height="20" rx="3" fill="#ffe066" class="twinkle2"/>"""


def tree(x, y):
    return (f'<rect x="{x - 5}" y="{y - 40}" width="10" height="40" rx="4" fill="#8d5a3b"/>'
            f'<g class="float2"><circle cx="{x}" cy="{y - 58}" r="24" fill="#58cc02"/>'
            f'<circle cx="{x - 16}" cy="{y - 44}" r="16" fill="#58a700"/><circle cx="{x + 16}" cy="{y - 44}" r="16" fill="#46a302"/></g>')


def scene_saludos():
    return (backdrop() + sun(190, 30) + cloud(60, 92)
            + person(132, "grape", "light", "short", "#4b2e1e", wave="left")
            + person(248, "orange", "brown", "bun", "#1f1f1f", "#0b4a6f", wave="right", bob="bob2")
            + bubble(18, 12, "Ciao!", "#a560e8") + bubble(262, 12, "¡Hola!", "#e08600", "pop2"),
            "Dos personas se saludan con la mano")


def scene_datos():
    card = f"""
<g class="float"><rect x="186" y="58" width="168" height="104" rx="14" fill="#fff" stroke="#e5e5e5" stroke-width="3"/>
<rect x="186" y="58" width="168" height="26" rx="14" fill="#1cb0f6"/><rect x="186" y="72" width="168" height="12" fill="#1cb0f6"/>
<rect x="200" y="96" width="46" height="52" rx="8" fill="#ddf4ff"/><circle cx="223" cy="114" r="11" fill="#f2b98f"/>
<path d="M205,148a18,16 0 0 1 36,0z" fill="#a560e8"/>
<rect x="258" y="98" width="82" height="9" rx="4" fill="#4b4b4b"/><rect x="258" y="116" width="60" height="8" rx="4" fill="#afafaf"/>
<rect x="258" y="132" width="72" height="8" rx="4" fill="#afafaf"/></g>"""
    phone = f"""
<g class="ring"><rect x="34" y="40" width="34" height="58" rx="8" fill="#4b4b4b"/><rect x="38" y="46" width="26" height="42" rx="3" fill="#58cc02"/></g>
<path class="twinkle" d="M76,44q10,8 0,18M84,36q18,16 0,34" fill="none" stroke="#ff9600" stroke-width="4" stroke-linecap="round"/>"""
    return (backdrop("#fff4cc") + card + phone
            + person(116, "grape", "tan", "long", "#2b2b2b", wave="right")
            + bubble(96, 2, "Me llamo…", "#1899d6", "pop", 120),
            "Una persona se presenta junto a su documento de identidad")


def scene_familia():
    return (backdrop() + sun(40, 34) + house(252, GROUND - 14) + tree(40, GROUND - 6)
            + person(118, "blue", "brown", "short", "#1f1f1f", "#0b4a6f", wave="left", scale=.92)
            + person(214, "rose", "light", "long", "#7a3b1e", "#5b2a6e", bob="bob2", scale=.9)
            + person(166, "orange", "tan", "curly", "#4b2e1e", "#3c2f7a", wave="right", scale=.58, y=GROUND + 8)
            + heart(166, 34, 1.6) + heart(128, 52, .9, "pulse twinkle") + heart(204, 50, .9, "pulse twinkle2"),
            "Una familia con una niña delante de su casa")


def scene_trabajo():
    desk = f"""
<rect x="150" y="{GROUND - 62}" width="200" height="12" rx="6" fill="#8d5a3b"/>
<rect x="164" y="{GROUND - 50}" width="10" height="50" fill="#6f4429"/><rect x="326" y="{GROUND - 50}" width="10" height="50" fill="#6f4429"/>
<rect x="206" y="{GROUND - 112}" width="84" height="50" rx="6" fill="#4b4b4b"/><rect x="212" y="{GROUND - 106}" width="72" height="38" rx="3" fill="#ddf4ff"/>
<g class="type"><rect x="220" y="{GROUND - 98}" width="40" height="5" rx="2" fill="#1cb0f6"/><rect x="220" y="{GROUND - 88}" width="54" height="5" rx="2" fill="#58cc02"/>
<rect x="220" y="{GROUND - 78}" width="30" height="5" rx="2" fill="#ff9600"/></g>
<rect x="196" y="{GROUND - 66}" width="104" height="6" rx="3" fill="#afafaf"/>
<g class="float2"><rect x="306" y="{GROUND - 88}" width="20" height="26" rx="4" fill="#fff" stroke="#e5e5e5" stroke-width="2"/>
<path class="smoke" d="M312,{GROUND - 92}q4,-6 0,-12" fill="none" stroke="#afafaf" stroke-width="3" stroke-linecap="round"/></g>"""
    clock = f"""
<circle cx="60" cy="52" r="30" fill="#fff" stroke="#4b4b4b" stroke-width="4"/>
<path d="M60,52V34" stroke="#4b4b4b" stroke-width="4" stroke-linecap="round"/>
<path class="tick" d="M60,52V30" stroke="#ff5c5c" stroke-width="3" stroke-linecap="round"/><circle cx="60" cy="52" r="4" fill="#4b4b4b"/>"""
    briefcase = f"""<g class="float"><rect x="20" y="{GROUND - 44}" width="56" height="40" rx="8" fill="#a560e8"/>
<rect x="38" y="{GROUND - 54}" width="20" height="12" rx="4" fill="none" stroke="#8a46cc" stroke-width="4"/>
<rect x="20" y="{GROUND - 28}" width="56" height="6" fill="#8a46cc"/></g>"""
    return (backdrop("#e8f7ff", grass=False) + f'<rect y="{GROUND}" width="{W}" height="{H - GROUND}" fill="#d9c7a8"/>'
            + clock + briefcase + person(128, "green", "light", "bun", "#7a3b1e", "#0b4a6f", wave="left") + desk,
            "Una persona trabaja en su escritorio con un portátil")


def scene_casa():
    return (backdrop() + sun(44, 34) + cloud(250, 30) + house(60, GROUND - 12, smoke=True).replace('width="100" height="62"', 'width="100" height="62"')
            + tree(210, GROUND - 6)
            + f'<g class="float"><rect x="286" y="{GROUND - 54}" width="62" height="34" rx="10" fill="#1cb0f6"/>'
              f'<rect x="280" y="{GROUND - 34}" width="74" height="20" rx="8" fill="#1899d6"/>'
              f'<rect x="286" y="{GROUND - 16}" width="8" height="12" fill="#4b4b4b"/><rect x="340" y="{GROUND - 16}" width="8" height="12" fill="#4b4b4b"/></g>'
            + person(250, "coral", "tan", "curly", "#2b2b2b", "#3c2f7a", wave="right", scale=.8)
            + bubble(196, 6, "Mi casa", "#e04444", "pop", 100),
            "Una persona enseña su casa, con un árbol y un sofá")


def scene_transporte():
    bus = f"""
<g class="drive"><rect x="60" y="{GROUND - 96}" width="190" height="78" rx="16" fill="#ff9600"/>
<rect x="60" y="{GROUND - 40}" width="190" height="10" fill="#e08600"/>
<rect x="74" y="{GROUND - 84}" width="34" height="30" rx="5" fill="#ddf4ff"/><rect x="116" y="{GROUND - 84}" width="34" height="30" rx="5" fill="#ddf4ff"/>
<rect x="158" y="{GROUND - 84}" width="34" height="30" rx="5" fill="#ddf4ff"/><rect x="202" y="{GROUND - 84}" width="36" height="58" rx="5" fill="#fff"/>
<circle cx="91" cy="{GROUND - 66}" r="9" fill="#f2b98f"/><circle cx="133" cy="{GROUND - 66}" r="9" fill="#8d5a3b"/><circle cx="175" cy="{GROUND - 66}" r="9" fill="#d99a6c"/>
<circle cx="246" cy="{GROUND - 30}" r="5" fill="#ffe066"/>
<g class="wheel"><circle cx="100" cy="{GROUND - 16}" r="16" fill="#4b4b4b"/><circle cx="100" cy="{GROUND - 16}" r="6" fill="#afafaf"/><path d="M100,{GROUND - 30}v28" stroke="#afafaf" stroke-width="3"/></g>
<g class="wheel"><circle cx="208" cy="{GROUND - 16}" r="16" fill="#4b4b4b"/><circle cx="208" cy="{GROUND - 16}" r="6" fill="#afafaf"/><path d="M208,{GROUND - 30}v28" stroke="#afafaf" stroke-width="3"/></g></g>"""
    stop = (f'<rect x="322" y="{GROUND - 110}" width="6" height="110" fill="#4b4b4b"/>'
            f'<rect x="304" y="{GROUND - 128}" width="42" height="30" rx="6" fill="#1cb0f6"/>'
            f'<text x="325" y="{GROUND - 106}" text-anchor="middle" font-size="20" font-weight="800" fill="#fff" font-family="system-ui,sans-serif">BUS</text>')
    road = (f'<rect y="{GROUND - 6}" width="{W}" height="{H - GROUND + 6}" fill="#636363"/>'
            f'<path d="M0,{GROUND + 10}h{W}" stroke="#fff" stroke-width="4" stroke-dasharray="22 16"/>')
    return (backdrop(grass=False) + sun(40, 32) + cloud(150, 28) + cloud(270, 44, "drift float")
            + f'<path d="M0,{GROUND - 6}V{GROUND - 50}h40v-30h36v20h44v-44h40v54h60v-26h50v36h110v40z" fill="#bfe8ff"/>'
            + road + stop + bus + person(290, "grape", "light", "long", "#4b2e1e", wave="left", scale=.6, y=GROUND - 2),
            "Un autobús llega a la parada donde espera una persona")


def scene_compras():
    stall = f"""
<rect x="30" y="{GROUND - 110}" width="8" height="110" fill="#8d5a3b"/><rect x="202" y="{GROUND - 110}" width="8" height="110" fill="#8d5a3b"/>
<path d="M18,{GROUND - 112}h204l-10,-30h-184z" fill="#ff5c5c"/>
<path d="M52,{GROUND - 142}l-6,30h34l2,-30zM120,{GROUND - 142}v30h34l-4,-30zM184,{GROUND - 142}l6,30h32l-10,-30z" fill="#fff"/>
<rect x="24" y="{GROUND - 52}" width="192" height="52" rx="6" fill="#d99a6c"/><rect x="24" y="{GROUND - 52}" width="192" height="10" fill="#8d5a3b"/>
<g class="float"><circle cx="56" cy="{GROUND - 62}" r="12" fill="#ff5c5c"/><circle cx="78" cy="{GROUND - 62}" r="12" fill="#ff5c5c"/><circle cx="67" cy="{GROUND - 78}" r="12" fill="#e04444"/></g>
<g class="float2"><circle cx="122" cy="{GROUND - 62}" r="12" fill="#ff9600"/><circle cx="144" cy="{GROUND - 62}" r="12" fill="#ff9600"/><circle cx="133" cy="{GROUND - 78}" r="12" fill="#e08600"/></g>
<g class="float"><path d="M176,{GROUND - 54}q-6,-26 14,-30q8,22-14,30z" fill="#ffe066"/><path d="M190,{GROUND - 54}q-4,-26 16,-28q6,22-16,28z" fill="#ffc800"/></g>
<rect x="88" y="{GROUND - 34}" width="62" height="22" rx="6" fill="#fff"/>
<text x="119" y="{GROUND - 18}" text-anchor="middle" font-size="15" font-weight="800" fill="#58a700" font-family="system-ui,sans-serif">2 €</text>"""
    bag = (f'<g transform="translate(-52,-72)"><rect x="-16" y="0" width="32" height="34" rx="5" fill="#58cc02"/>'
           f'<path d="M-9,0q9,-18 18,0" fill="none" stroke="#58a700" stroke-width="4"/></g>')
    coins = (f'<g class="pop"><circle cx="330" cy="52" r="14" fill="#ffc800" stroke="#e0a800" stroke-width="3"/>'
             f'<text x="330" y="58" text-anchor="middle" font-size="16" font-weight="800" fill="#8a5a00" font-family="system-ui,sans-serif">€</text></g>'
             f'<g class="pop2"><circle cx="352" cy="88" r="11" fill="#ffc800" stroke="#e0a800" stroke-width="3"/></g>')
    return (backdrop() + cloud(250, 30) + stall + coins
            + person(286, "blue", "brown", "curly", "#1f1f1f", "#3c2f7a", wave="right", bob="bob2", holding=bag),
            "Una persona compra fruta en un puesto del mercado")


def scene_historias():
    stars = "".join(f'<path class="{c}" transform="translate({x},{y}) scale({s})" d="M0,-10l3,7l7,3l-7,3l-3,7l-3,-7l-7,-3l7,-3z" fill="#ffe066"/>'
                    for x, y, s, c in [(120, 30, 1.2, "twinkle"), (150, 70, .8, "twinkle2"), (300, 26, 1, "twinkle2"),
                                       (348, 74, .8, "twinkle"), (236, 48, .7, "twinkle"), (160, 22, .9, "twinkle2")])
    moon = '<g class="float"><circle cx="330" cy="46" r="0" fill="none"/><path transform="translate(-150,6)" d="M196,20a26,26 0 1 0 22,40a20,20 0 1 1-22,-40z" fill="#fff4cc"/></g>'
    book = (f'<g transform="translate(0,-58)"><path d="M-34,0q17,-10 34,0v30q-17,-10-34,0z" fill="#fff" stroke="#e5e5e5" stroke-width="2"/>'
            f'<path d="M0,0q17,-10 34,0v30q-17,-10-34,0z" fill="#fff" stroke="#e5e5e5" stroke-width="2"/>'
            f'<path d="M-26,6q9,-4 18,0M-26,14q9,-4 18,0M8,6q9,-4 18,0M8,14q9,-4 18,0" stroke="#1cb0f6" stroke-width="3" fill="none" stroke-linecap="round"/></g>')
    thought = f"""
<g class="pop"><ellipse cx="80" cy="60" rx="52" ry="36" fill="#fff"/><circle cx="118" cy="104" r="8" fill="#fff"/><circle cx="130" cy="120" r="5" fill="#fff"/>
<path d="M52,74l14,-26l12,16l8,-8l14,18z" fill="#58cc02"/><circle cx="100" cy="46" r="7" fill="#ffc800"/></g>
<g class="pop2"><ellipse cx="306" cy="110" rx="48" ry="32" fill="#fff"/><circle cx="262" cy="140" r="8" fill="#fff"/><circle cx="250" cy="154" r="5" fill="#fff"/>
<rect x="284" y="94" width="44" height="32" rx="5" fill="#ff5c5c"/><rect x="284" y="94" width="44" height="10" fill="#e04444"/>
<text x="306" y="121" text-anchor="middle" font-size="15" font-weight="800" fill="#fff" font-family="system-ui,sans-serif">14</text></g>"""
    return (backdrop("#3c2f7a", grass=False) + f'<path d="M0,{GROUND - 10}Q190,{GROUND - 34} 380,{GROUND - 10}V{H}H0Z" fill="#2a2060"/>'
            + stars + moon + thought
            + person(190, "rose", "tan", "bun", "#2b2b2b", "#1f1750", holding=book),
            "Una persona lee un libro y recuerda un viaje y una fecha")


SCENES = {"saludos": scene_saludos, "datos": scene_datos, "familia": scene_familia, "trabajo": scene_trabajo,
          "casa": scene_casa, "transporte": scene_transporte, "compras": scene_compras, "historias": scene_historias}


def mascot_moods():
    """El personaje de la app en sus cinco ánimos, con el mismo lienzo para que no salte al cambiar."""
    def guide(**extra):
        return person(0, shirt="green", skin="tan", hair_style="curly", y=0, **extra)

    stars = "".join(f'<path class="{cls}" d="M{x},{y - 9}l3,6 6,3-6,3-3,6-3,-6-6,-3 6,-3z" fill="#ff9600"/>'
                    for x, y, cls in [(-58, -150, "twinkle"), (60, -120, "twinkle2")])
    # Pulgar arriba: anima a reintentar sin que fallar parezca un castigo.
    thumb = ('<g class="float"><rect x="44" y="-92" width="9" height="22" rx="4.5" fill="#d99a6c"/>'
             '<rect x="38" y="-76" width="26" height="22" rx="9" fill="#d99a6c"/>'
             '<path d="M50,-69h12M50,-62h12" stroke="#b97d52" stroke-width="2" stroke-linecap="round"/></g>')
    cup = ('<g class="float"><path d="M-26,-74h-8a10,10 0 0 0 10,20M26,-74h8a10,10 0 0 1-10,20" fill="none" stroke="#e08600" stroke-width="5"/>'
           '<path d="M-24,-80h48v14a24,24 0 0 1-48,0z" fill="#ffc800" stroke="#e08600" stroke-width="3" stroke-linejoin="round"/>'
           '<rect x="-5" y="-43" width="10" height="12" fill="#e08600"/><rect x="-18" y="-33" width="36" height="10" rx="3" fill="#a560e8"/>'
           '<path d="M0,-73l3,6 7,1-5,5 1,7-6,-3-6,3 1,-7-5,-5 7,-1z" fill="#fff"/>'
           '<circle cx="-25" cy="-52" r="9" fill="#d99a6c"/><circle cx="25" cy="-52" r="9" fill="#d99a6c"/></g>')
    confetti = "".join(f'<rect class="{cls}" x="{x}" y="{y}" width="9" height="9" rx="2" fill="{color}"/>'
                       for x, y, color, cls in [(-68, -176, "#ff5c5c", "float"), (-34, -186, "#1cb0f6", "float2"),
                                                (30, -184, "#a560e8", "float"), (62, -170, "#ffc800", "float2"),
                                                (-70, -82, "#a560e8", "float2"), (64, -74, "#ff5c5c", "float")])
    return {"idle": guide(), "happy": guide(wave="right", mouth=GRIN) + stars,
            "retry": guide() + thumb, "party": guide(wave="both", mouth=GRIN) + confetti,
            "trophy": guide(mouth=GRIN, holding=cup) + confetti}


def write_mascot():
    MASCOT_OUT.mkdir(parents=True, exist_ok=True)
    for mood, body in mascot_moods().items():
        svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="-80 -190 160 200">'
               f"<style>{STYLE.strip()}</style>{body}</svg>\n")
        (MASCOT_OUT / f"{mood}.svg").write_text(svg, encoding="utf-8")
        print(f"mascot/{mood}.svg  {len(svg) / 1024:.1f} KB")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for name, build in SCENES.items():
        body, label = build()
        svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" role="img" aria-label="{label}">'
               f"<title>{label}</title><style>{STYLE.strip()}</style>{body}</svg>\n")
        (OUT / f"{name}.svg").write_text(svg, encoding="utf-8")
        print(f"{name}.svg  {len(svg) / 1024:.1f} KB  — {label}")

    write_mascot()


if __name__ == "__main__":
    main()
