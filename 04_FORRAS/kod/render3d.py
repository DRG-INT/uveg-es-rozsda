"""A könyv számítógépes jelenetei Blenderrel (Cycles). Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
from mathutils import Vector, noise

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
SZAM = 2  # a kapuház hat ablaka ezt a számot mutatja kettes számrendszerben
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1760, h=2460, minta=96):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 32 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 8
    s.cycles.transparent_max_bounces = 16
    s.cycles.volume_bounces = 1
    s.cycles.sample_clamp_indirect = 4
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 94
    s.view_settings.view_transform = "AgX"
    s.view_settings.look = "AgX - Medium High Contrast"
    s.world = bpy.data.worlds.new("V")
    s.world.use_nodes = True
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, emi=None, ero=0.0, nyujt=(1, 1, 1), tav=0.1):
    """Fizikai anyag zajos színnel és domborzattal; nyujt: a zaj tengelyenkénti sűrűsége."""
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc, mp = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeMapping")
        mp.inputs["Scale"].default_value = nyujt
        li.new(tc.outputs["Object"], mp.inputs["Vector"])
    if zaj:
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(mp.outputs["Vector"], t.inputs["Vector"])
        r = n.new("ShaderNodeValToRGB")
        r.color_ramp.elements[0].position = 0.5 - zaj / 2
        r.color_ramp.elements[1].position = 0.5 + zaj / 2
        r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
        r.color_ramp.elements[1].color = (*szin, 1)
        li.new(t.outputs["Fac"], r.inputs["Fac"])
        li.new(r.outputs["Color"], b.inputs["Base Color"])
    if bump:
        t2 = n.new("ShaderNodeTexNoise")
        t2.inputs["Scale"].default_value = skala * 5
        t2.inputs["Detail"].default_value = 8
        li.new(mp.outputs["Vector"], t2.inputs["Vector"])
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        bu.inputs["Distance"].default_value = tav
        li.new(t2.outputs["Fac"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def fenyes(nev, szin, ero, latszo):
    """Világító felület: a kamera felé „latszo", minden más irányba „ero" erősséggel, így nem ég ki a képen."""
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, e, lp, mr = n.new("ShaderNodeOutputMaterial"), n.new("ShaderNodeEmission"), n.new("ShaderNodeLightPath"), n.new("ShaderNodeMapRange")
    e.inputs["Color"].default_value = (*szin, 1)
    mr.inputs["To Min"].default_value, mr.inputs["To Max"].default_value = ero, latszo
    li.new(lp.outputs["Is Camera Ray"], mr.inputs["Value"])
    li.new(mr.outputs["Result"], e.inputs["Strength"])
    li.new(e.outputs[0], ki.inputs["Surface"])
    return m


def tuzfeny(nev):
    """A műhely nyitott ajtaja: alul izzó parázs, fölfelé sötétedő füstös vörös; a környezetére egyenletes narancs fénnyel süt."""
    m = fenyes(nev, (1.0, 0.20, 0.025), 14, 1.15)
    n, li = m.node_tree.nodes, m.node_tree.links
    e, lp = n["Emission"], n["Light Path"]
    tc, sep, r, kev = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeSeparateXYZ"), n.new("ShaderNodeValToRGB"), n.new("ShaderNodeMix")
    kev.data_type = "RGBA"
    q = r.color_ramp
    q.elements[0].position, q.elements[0].color = 0.0, (1.0, 0.52, 0.10, 1)
    q.elements[1].position, q.elements[1].color = 1.0, (0.10, 0.010, 0.002, 1)
    k = q.elements.new(0.42)
    k.color = (0.95, 0.17, 0.012, 1)
    li.new(tc.outputs["Generated"], sep.inputs[0])
    li.new(sep.outputs["Z"], r.inputs[0])
    li.new(lp.outputs["Is Camera Ray"], kev.inputs["Factor"])
    be = [x for x in kev.inputs if x.type == "RGBA"]
    be[0].default_value = (1.0, 0.20, 0.025, 1)
    li.new(r.outputs["Color"], be[1])
    li.new(next(x for x in kev.outputs if x.type == "RGBA"), e.inputs["Color"])
    return m


def uveganyag():
    """Vékony üvegtábla: többnyire átlátszó, ferdén nézve tükröz; a párától kicsit világít is."""
    m = bpy.data.materials.new("uveg")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, mix, mix2 = n.new("ShaderNodeOutputMaterial"), n.new("ShaderNodeMixShader"), n.new("ShaderNodeMixShader")
    at, gl, em, fr = n.new("ShaderNodeBsdfTransparent"), n.new("ShaderNodeBsdfGlossy"), n.new("ShaderNodeEmission"), n.new("ShaderNodeFresnel")
    at.inputs["Color"].default_value = (0.86, 0.95, 0.93, 1)
    gl.inputs["Roughness"].default_value = 0.04
    em.inputs["Color"].default_value = (0.55, 0.95, 0.72, 1)
    em.inputs["Strength"].default_value = 0.22
    fr.inputs["IOR"].default_value = 1.5
    mix2.inputs["Fac"].default_value = 0.16
    li.new(at.outputs[0], mix2.inputs[1])
    li.new(em.outputs[0], mix2.inputs[2])
    li.new(fr.outputs[0], mix.inputs["Fac"])
    li.new(mix2.outputs[0], mix.inputs[1])
    li.new(gl.outputs[0], mix.inputs[2])
    li.new(mix.outputs[0], ki.inputs["Surface"])
    return m


def kozet(nev, a, b, skala=0.55, sotet=0.35):
    """Falazott kő: téglaminta domborzattal, zajos színnel."""
    m = anyag(nev, a, 0.92, 0.55, 0.6, b, 0.35, tav=0.12)
    n, li = m.node_tree.nodes, m.node_tree.links
    p = n["Principled BSDF"]
    tc, t = n.new("ShaderNodeNewGeometry"), n.new("ShaderNodeTexBrick")
    kombi, sep = n.new("ShaderNodeCombineXYZ"), n.new("ShaderNodeSeparateXYZ")
    ossz = n.new("ShaderNodeMath")
    li.new(tc.outputs["Position"], sep.inputs[0])
    li.new(sep.outputs["X"], ossz.inputs[0])
    li.new(sep.outputs["Y"], ossz.inputs[1])
    li.new(ossz.outputs[0], kombi.inputs["X"])
    li.new(sep.outputs["Z"], kombi.inputs["Y"])
    li.new(kombi.outputs[0], t.inputs["Vector"])
    t.inputs["Scale"].default_value = 1.0
    t.inputs["Brick Width"].default_value, t.inputs["Row Height"].default_value = 1.05 * skala / 0.55, 0.42 * skala / 0.55
    t.inputs["Mortar Size"].default_value = 0.022
    t.inputs["Mortar Smooth"].default_value = 0.3
    t.inputs["Color1"].default_value = (1, 1, 1, 1)
    t.inputs["Color2"].default_value = (0.72, 0.72, 0.72, 1)
    t.inputs["Mortar"].default_value = (sotet, sotet, sotet, 1)
    sz = n.new("ShaderNodeMix")
    sz.data_type, sz.blend_type = "RGBA", "MULTIPLY"
    sz.inputs[0].default_value = 0.85
    regi = p.inputs["Base Color"].links[0].from_socket
    li.new(regi, sz.inputs[6])
    li.new(t.outputs["Color"], sz.inputs[7])
    li.new(sz.outputs[2], p.inputs["Base Color"])
    return m


def halo(nev, v, f, m, sima=False):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def csonka(x, y, z, a, b, a2, b2, h, m, nev="kocka"):
    """Csonka gúla: alap a×b, tető a2×b2 (teljes méretek)."""
    v = [(x + s * p / 2, y + t * q / 2, zz) for zz, p, q in ((z, a, b), (z + h, a2, b2)) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    return halo(nev, v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)


def kocka(x, y, z, a, b, h, m, w=0.0):
    o = csonka(x, y, z, a, b, a, b, h, m)
    if w:
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = w, 2
    return o


def gomb(x, y, z, r, m, sx=1, sy=1, sz=1, n=3):
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=n, radius=r, location=(x, y, z))
    o = bpy.context.object
    o.scale = (sx, sy, sz)
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = True
    return o


def henger(x, y, z, r, h, m, r2=None, n=32, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = len(p.vertices) == 4
    return o


def rudak(nev, vonalak, r, m):
    """Sok vékony rúd egyetlen görbeként."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.bevel_depth, c.bevel_resolution = "3D", r, 1
    for L in vonalak:
        s = c.splines.new("POLY")
        s.points.add(len(L) - 1)
        for p, q in zip(s.points, L, strict=True):
            p.co = (*q, 1)
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def lap(nev, korvonalak, vastag, m, hely=(0, 0, 0), rot=(math.pi / 2, 0, 0), el=0.0):
    """Kihúzott síkidom lyukakkal: az első körvonal a külső. Helyi síkja alapból az xz."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.fill_mode, c.extrude, c.bevel_depth = "2D", "BOTH", vastag / 2, el
    for K in korvonalak:
        s = c.splines.new("POLY")
        s.points.add(len(K) - 1)
        for p, q in zip(s.points, K, strict=True):
            p.co = (q[0], q[1], 0, 1)
        s.use_cyclic_u = True
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    o.location, o.rotation_euler = hely, rot
    bpy.context.scene.collection.objects.link(o)
    return o


def boltiv(x, z, w, h, n=16):
    """Félköríves nyílás körvonala; (x, z) az alja közepe, h a teljes magasság."""
    r = w / 2
    return [(x - r, z), (x - r, z + h - r)] + [(x - r * math.cos(math.pi * i / n), z + h - r + r * math.sin(math.pi * i / n)) for i in range(1, n)] + [(x + r, z + h - r), (x + r, z)]


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut a +y iránytól jobbra, fok; mag: magasság, fok."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    o.visible_glossy = szog < 20  # a széles kitöltő fény ne látsszon korongként az üvegen
    bpy.context.scene.collection.objects.link(o)


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tukor=True):
    d = bpy.data.lights.new("l", "POINT")
    d.energy, d.color, d.shadow_soft_size = w, szin, r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    o.visible_camera, o.visible_transmission, o.visible_glossy = False, False, tukor
    bpy.context.scene.collection.objects.link(o)


def eg(szintek, ero=1.0):
    """Égbolt színátmenettel; szintek: (magasság 0–1, szín) párok a látóhatártól a zenitig."""
    t = bpy.context.scene.world.node_tree
    n, li = t.nodes, t.links
    n.clear()
    ki, bg = n.new("ShaderNodeOutputWorld"), n.new("ShaderNodeBackground")
    bg.inputs["Strength"].default_value = ero
    tc, s, r = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeSeparateXYZ"), n.new("ShaderNodeValToRGB")
    li.new(tc.outputs["Generated"], s.inputs["Vector"])
    li.new(s.outputs["Z"], r.inputs["Fac"])
    c = r.color_ramp
    c.interpolation = "B_SPLINE"
    for i, (h, sz) in enumerate(szintek):
        e = c.elements[i] if i < 2 else c.elements.new(h)
        e.position, e.color = h, (*sz, 1)
    li.new(r.outputs["Color"], bg.inputs["Color"])
    li.new(bg.outputs["Background"], ki.inputs["Surface"])


def kamera(hely, cel, mm=35, fst=None, tav=None, fel=0.0, old=0.0):
    d = bpy.data.cameras.new("k")
    d.lens, d.clip_end, d.sensor_fit, d.shift_y, d.shift_x = mm, 200000, "HORIZONTAL", fel, old
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


# ---------- a két sziget ----------
def anyagok():
    return {
        "vaz": anyag("vaz", (0.62, 0.68, 0.66), 0.45, fem=0.3),
        "uveg": uveganyag(),
        "ko": kozet("ko", (0.50, 0.45, 0.37), (0.30, 0.27, 0.23)),
        "ko2": kozet("ko2", (0.42, 0.38, 0.32), (0.24, 0.22, 0.19), 0.8),
        "rozsda": anyag("rozsda", (0.50, 0.15, 0.045), 0.72, 0.6, 1.4, (0.17, 0.05, 0.03), 0.18, 0.25, nyujt=(1.6, 1.6, 0.35), tav=0.05),
        "rozsda2": anyag("rozsda2", (0.34, 0.10, 0.04), 0.65, 0.5, 2.5, (0.10, 0.035, 0.025), 0.2, 0.4, tav=0.05),
        "vas": anyag("vas", (0.05, 0.05, 0.055), 0.5, 0.5, 3, (0.02, 0.02, 0.022), 0.2, 0.7),
        "cserep": anyag("cserep", (0.10, 0.12, 0.15), 0.6, 0.5, 1.2, (0.05, 0.06, 0.08), 0.5, nyujt=(3, 3, 1), tav=0.1),
        "lomb": anyag("lomb", (0.10, 0.24, 0.06), 0.6, 0.5, 1.4, (0.03, 0.10, 0.03)),
        "torzs": anyag("torzs", (0.18, 0.11, 0.06), 0.9, 0.4, 4),
        "fa": anyag("fa", (0.22, 0.14, 0.08), 0.8, 0.5, 2, (0.10, 0.06, 0.035), 0.3, nyujt=(1, 1, 6)),
        "meleg": fenyes("meleg", (1.0, 0.42, 0.09), 7, 1.5),
        "tuz": tuzfeny("tuz"),
        "ablak": fenyes("ablak", (1.0, 0.52, 0.10), 16, 2.6),
        "sotet": anyag("sotet", (0.012, 0.016, 0.024), 0.8),
        "ember": anyag("ember", (0.02, 0.018, 0.02), 0.9),
    }


def sziget(cx, cy, a, b, h, mag, lapos=0.62):
    """Sziklás sziget: lapos tető, töredezett part."""
    n = 230
    v, f = [], []
    for j in range(n + 1):
        for i in range(n + 1):
            x, y = (i / n * 2 - 1) * 1.25, (j / n * 2 - 1) * 1.25
            sz = math.atan2(y, x)
            r = math.hypot(x, y) * (1 + 0.16 * noise.noise(Vector((math.cos(sz) * 1.7, math.sin(sz) * 1.7, mag))) + 0.07 * noise.noise(Vector((math.cos(sz) * 5, math.sin(sz) * 5, mag + 3))))
            t = min(1, max(0, (r - lapos) / (1.0 - lapos)))
            z = h * (1 - t * t * (3 - 2 * t)) - 1.6 * t
            p = Vector((x * a, y * b, mag * 9.0))
            z += t * (1 - t) * 4 * (1.6 * noise.fractal(p * 0.32, 0.9, 2.1, 6) - 0.9 * abs(noise.noise(p * 0.8)) + 0.35 * noise.noise(p * 2.3) - 0.3 * abs(noise.noise(p * 4.1)))
            z += 0.10 * noise.noise(p * 0.8) * (1 - t)
            v.append((cx + x * a, cy + y * b, z))
    for j in range(n):
        for i in range(n):
            k = j * (n + 1) + i
            f.append((k, k + 1, k + n + 2, k + n + 1))
    m = anyag("szikla", (0.30, 0.27, 0.235), 0.93, 0.45, 0.9, (0.085, 0.078, 0.075), 1.0, tav=0.6)
    # fű a vízszintes részeken
    nd, li = m.node_tree.nodes, m.node_tree.links
    p = nd["Principled BSDF"]
    regi = p.inputs["Base Color"].links[0].from_socket
    geo, sep, ra, mix = nd.new("ShaderNodeNewGeometry"), nd.new("ShaderNodeSeparateXYZ"), nd.new("ShaderNodeValToRGB"), nd.new("ShaderNodeMix")
    mix.data_type = "RGBA"
    li.new(geo.outputs["True Normal"], sep.inputs[0])
    li.new(sep.outputs["Z"], ra.inputs["Fac"])
    ra.color_ramp.elements[0].position, ra.color_ramp.elements[1].position = 0.80, 0.95
    li.new(ra.outputs["Color"], mix.inputs[0])
    li.new(regi, mix.inputs[6])
    mix.inputs[7].default_value = (0.075, 0.11, 0.035, 1)
    li.new(mix.outputs[2], p.inputs["Base Color"])
    return halo("sziget", v, f, m, True)


def palma(x, y, z, h, M, r=2.0, db=11, mag=0):
    q = random.Random(mag)
    henger(x, y, z, 0.13, h, M["torzs"], 0.08, 10)
    v, f = [], []
    for i in range(db):
        a = 2 * math.pi * i / db + q.uniform(-0.2, 0.2)
        L, fel = r * q.uniform(0.8, 1.15), q.uniform(0.5, 1.1)
        k0 = len(v)
        for t in range(9):
            u = t / 8
            cx, cy, cz = x + math.cos(a) * L * u, y + math.sin(a) * L * u, z + h + fel * u * 1.6 - 1.9 * u * u
            w = 0.26 * math.sin(math.pi * (0.12 + 0.88 * u)) + 0.02
            for s in (-1, 0, 1):
                v.append((cx - math.sin(a) * w * s, cy + math.cos(a) * w * s, cz - abs(s) * w * 0.5))
        for t in range(8):
            for s in (0, 1):
                p = k0 + t * 3 + s
                f.append((p, p + 1, p + 4, p + 3))
    halo("palma", v, f, M["lomb"])


def bokor(x, y, z, r, M, db=150):
    v, f = [], []
    for _ in range(db):
        a, h = rnd.uniform(0, 2 * math.pi), rnd.uniform(-0.25, 1)
        k = math.sqrt(1 - h * h) * r * rnd.uniform(0.6, 1.05)
        p = Vector((x + k * math.cos(a), y + k * math.sin(a), z + r * 1.25 * h * rnd.uniform(0.75, 1.1)))
        ki = Vector((math.cos(a), math.sin(a), rnd.uniform(-0.2, 0.9))).normalized()
        old = ki.cross(Vector((0, 0, 1))).normalized()
        L, w = r * rnd.uniform(0.28, 0.5), r * rnd.uniform(0.09, 0.16)
        i = len(v)
        v += [p, p + ki * L * 0.5 + old * w, p + ki * L, p + ki * L * 0.5 - old * w]
        f.append((i, i + 1, i + 2, i + 3))
    halo("bokor", v, f, M["lomb"])


def uveghaz(x0, y0, z0, M, a=8.6, b=3.9, h=4.3):
    """Pálmaház: hosszú hajó lekerekített végekkel, rajta kupola. Bordák, táblák, növények, benti fény."""

    def hajo(u, v, k=1.0):
        g = max(0.0, 1 - abs(u) ** 3.6) ** (1 / 3.0)
        c, s = math.cos(v), math.sin(v)
        return (x0 + a * k * u, y0 + b * k * math.copysign(abs(c) ** 0.62, c) * g, z0 + 0.9 + h * k * max(0, s) ** 0.72 * (0.25 + 0.75 * g))

    ka, kb, dob, kh = 4.0, 3.0, 1.5, 3.3
    kz = z0 + 0.9 + h * 0.93

    def kupola(t, v, k=1.0):
        """t: körbe, v: 0 a dob alja, 1 a dob teteje, 2 a csúcs."""
        if v <= 1:
            r, z = 1.0, dob * v
        else:
            w = (v - 1) * math.pi / 2
            r, z = math.cos(w) ** 0.72, dob + kh * math.sin(w) ** 0.95
        return (x0 + ka * k * r * math.cos(t), y0 + kb * k * r * math.sin(t), kz + z * k)

    def felulet(fv, U, V, m, nev):
        v = [fv(u, w) for u in U for w in V]
        q = len(V)
        halo(nev, v, [(i * q + j, i * q + j + 1, (i + 1) * q + j + 1, (i + 1) * q + j) for i in range(len(U) - 1) for j in range(q - 1)], m, True)

    U, V = [i / 24 - 1 for i in range(49)], [math.pi * i / 24 for i in range(25)]
    felulet(lambda u, v: hajo(u, v, 0.995), U, V, M["uveg"], "hajo")
    T, W = [2 * math.pi * i / 48 for i in range(49)], [i / 12 for i in range(25)]
    felulet(lambda t, v: kupola(t, v, 0.995), T, W, M["uveg"], "kupola")
    vo = [[hajo(i / 12 - 1, v) for v in V] for i in range(1, 24)]
    vo += [[hajo(u, math.pi * j / 10) for u in U] for j in range(1, 10)]
    rudak("borda", vo, 0.045, M["vaz"])
    vk = [[kupola(2 * math.pi * i / 24, v) for v in W] for i in range(24)]
    vk += [[kupola(t, v) for t in T] for v in (0.5, 1.33, 1.6, 1.82)]
    rudak("kborda", vk, 0.04, M["vaz"])
    rudak("ov", [[kupola(t, v) for t in T] for v in (0, 1)] + [[hajo(i / 6 - 1, v) for v in V] for i in (3, 9)], 0.10, M["vaz"])
    csucs = kz + dob + kh
    henger(x0, y0, csucs - 0.1, 0.06, 1.7, M["vaz"], 0.02, 10)
    gomb(x0, y0, csucs + 0.75, 0.2, M["vaz"])
    # lábazat és bejárat
    kocka(x0, y0, z0 - 0.6, 2 * a + 0.7, 2 * b + 0.7, 1.5, M["ko2"], 0.06)
    kocka(x0, y0 - b - 0.9, z0 - 0.6, 3.0, 1.9, 1.3, M["ko2"], 0.05)
    kapu = [[(x0 + p[0], y0 - b - 0.62, z0 + 0.7 + p[1]) for p in boltiv(0, 0, w, hh)] for w, hh in ((2.1, 3.0), (1.05, 2.5))]
    rudak("bejarat", kapu, 0.09, M["vaz"])
    halo("ajto", kapu[1], [tuple(range(len(kapu[1])))], M["uveg"])
    # növények
    for x, y, m, r, k in (
        (-6.4, 0.6, 1.7, 1.5, 1),
        (-4.2, -0.9, 2.2, 1.6, 2),
        (-1.7, 0.7, 5.2, 2.0, 3),
        (1.3, -0.5, 6.1, 2.2, 4),
        (3.9, 0.8, 2.4, 1.7, 5),
        (6.3, -0.5, 1.8, 1.5, 6),
        (0.1, 1.3, 3.6, 1.8, 7),
    ):
        palma(x0 + x, y0 + y, z0 + 0.9, m, M, r, 11, k)
    for _ in range(34):
        u = rnd.uniform(-0.88, 0.88)
        bokor(x0 + a * u, y0 + rnd.choice((-1, 1)) * rnd.uniform(1.2, 2.6), z0 + 1.15, rnd.uniform(0.45, 0.85), M)
    for x, w in ((-5.6, 260), (-2.2, 330), (2.2, 330), (5.6, 260)):
        pont(x0 + x, y0, z0 + 2.2, w, (1.0, 0.84, 0.50), 0.35, False)
    pont(x0, y0, kz + 1.2, 260, (0.9, 1.0, 0.62), 0.5, False)


def hullamlemez(nev, L, H, tav, m, teteje=None, amp=0.055, hull=0.34):
    """Hullámlemez a helyi xz síkban, y a hullám; teteje(x): meddig ér."""
    n = int(L / hull * 8)
    v, f = [], []
    for i in range(n + 1):
        x = L * i / n
        y = amp * math.sin(2 * math.pi * x / hull)
        v += [(x, y, 0), (x, y, teteje(x) if teteje else H)]
    f = [(2 * i, 2 * i + 2, 2 * i + 3, 2 * i + 1) for i in range(n)]
    o = halo(nev, v, f, m, True)
    k = o.modifiers.new("v", "SOLIDIFY")
    k.thickness = tav
    return o


def vashaz(x0, y0, z0, M, a=11.0, b=7.0, fal=4.0, ger=7.2):
    """Műhely hullámlemezből: nyitott kapu, három ablak, kémény, daru, fogaskerék."""
    kocka(x0, y0, z0 - 0.7, a + 0.8, b + 0.8, 1.1, M["ko2"], 0.06)
    z = z0 + 0.4
    e = hullamlemez("eleje", a, fal, 0.03, M["rozsda"])
    e.location = (x0 - a / 2, y0 - b / 2, z)
    h = hullamlemez("hatul", a, fal, 0.03, M["rozsda"])
    h.location = (x0 - a / 2, y0 + b / 2, z)
    for s in (-1, 1):
        o = hullamlemez("orom", b, fal, 0.03, M["rozsda"], lambda x: fal + (ger - fal) * (1 - abs(x - b / 2) / (b / 2)))
        o.rotation_euler = (0, 0, math.pi / 2)
        o.location = (x0 + s * a / 2, y0 - b / 2, z)
        t = hullamlemez("teto", a + 1.4, math.hypot(b / 2 + 0.7, (ger - fal) * (1 + 1.4 / b)), 0.04, M["rozsda2"], None, 0.07, 0.42)
        dolt = math.atan2(ger - fal, b / 2)
        t.rotation_euler = (s * (math.pi / 2 - dolt), 0, 0)
        t.location = (x0 - a / 2 - 0.7, y0 + s * (b / 2 + 0.7), z + fal - 0.7 * math.tan(dolt) + 0.06)
    kocka(x0, y0, z + ger - 0.02, a + 1.5, 0.5, 0.16, M["rozsda2"], 0.03)
    y = y0 - b / 2 - 0.1
    # nyitott tolókapu, mögötte a tűz fénye
    kocka(x0 + 1.4, y + 0.02, z, 2.7, 0.06, 3.0, M["tuz"])
    for x in (0.0, 2.8):
        kocka(x0 + x, y - 0.1, z, 0.18, 0.2, 3.1, M["vas"])
    kocka(x0 + 2.4, y - 0.16, z + 3.05, 5.6, 0.14, 0.16, M["vas"])
    o = hullamlemez("toloajto", 2.3, 3.0, 0.03, M["rozsda2"], None, 0.04, 0.26)
    o.location = (x0 + 2.55, y - 0.2, z)
    kocka(x0 + 1.05, y - 0.35, z, 0.7, 0.5, 0.75, M["vas"])  # üllő tuskója
    kocka(x0 + 1.05, y - 0.35, z + 0.75, 1.0, 0.32, 0.24, M["vas"], 0.05)
    for x in (-4.3, -2.6):
        kocka(x0 + x, y - 0.02, z + 1.5, 1.2, 0.08, 1.3, M["meleg"])
        for d in (-0.6, 0, 0.6):
            kocka(x0 + x + d, y - 0.08, z + 1.45, 0.08, 0.1, 1.4, M["vas"])
        for d in (0, 0.65, 1.3):
            kocka(x0 + x, y - 0.08, z + 1.46 + d, 1.28, 0.1, 0.08, M["vas"])
    # ablak a bal oromfalon, a híd felé
    kocka(x0 - a / 2 - 0.09, y0 - 0.9, z + 1.5, 0.08, 1.4, 1.3, M["meleg"])
    for d in (-0.7, 0, 0.7):
        kocka(x0 - a / 2 - 0.14, y0 - 0.9 + d, z + 1.45, 0.1, 0.08, 1.4, M["vas"])
    kocka(x0 - a / 2 - 0.14, y0 - 0.9, z + 2.1, 0.1, 1.48, 0.08, M["vas"])
    # kémény
    kx, ky = x0 + 3.4, y0 + 1.0
    henger(kx, ky, z + 4.0, 0.62, 6.6, M["rozsda2"], 0.52, 24)
    for d in (5.8, 7.9, 10.4):
        henger(kx, ky, z + d, 0.72, 0.22, M["vas"], None, 24)
    # daru a parton
    dx, dy = x0 + a / 2 + 1.6, y0 - b / 2 - 0.4
    kocka(dx, dy, z0 - 0.4, 0.42, 0.42, 6.4, M["vas"], 0.03)
    rudak(
        "gem",
        [[(dx, dy, z0 + 5.6), (dx + 0.6, dy - 3.6, z0 + 7.2)], [(dx, dy, z0 + 3.6), (dx + 0.4, dy - 2.4, z0 + 6.6)], [(dx + 0.6, dy - 3.6, z0 + 7.2), (dx + 0.6, dy - 3.6, z0 + 2.6)]],
        0.10,
        M["vas"],
    )
    # fogaskerék a falnak döntve, hordók
    n, R = 18, 1.15
    P = []
    for i in range(n):
        for d, r in ((0.0, R), (0.28, R), (0.36, R * 1.16), (0.64, R * 1.16), (0.72, R)):
            t = 2 * math.pi * (i + d) / n
            P.append((r * math.cos(t), r * math.sin(t)))
    lyuk = [
        [(rr * math.cos(-2 * math.pi * i / 24) + ox, rr * math.sin(-2 * math.pi * i / 24) + oz) for i in range(24)]
        for ox, oz, rr in ((0, 0, 0.2), *((0.62 * math.cos(k * math.pi / 3), 0.62 * math.sin(k * math.pi / 3), 0.22) for k in range(6)))
    ]
    lap("fogaskerek", [P, *lyuk], 0.26, M["rozsda2"], (x0 - 4.9, y - 0.75, z0 + 1.55), (math.radians(78), 0, 0), 0.02)
    for x, d in ((-3.2, -0.9), (-2.35, -1.05), (-2.8, -1.7)):
        henger(x0 + x, y + d, z0 + 0.1, 0.4, 1.15, M["rozsda"], None, 20)
        for q in (0.25, 0.85):
            henger(x0 + x, y + d, z0 + 0.1 + q, 0.43, 0.07, M["vas"], None, 20)
    pont(x0 + 1.4, y - 1.6, z + 1.6, 210, (1.0, 0.36, 0.10), 0.5)
    return kx, ky, z + 10.6


def fust(x, y, z, M_=None):
    """Kéményfüst: sűrűség zajból, felfelé és oldalra oszlik."""
    del M_
    m = bpy.data.materials.new("fust")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, v = n.new("ShaderNodeOutputMaterial"), n.new("ShaderNodeVolumePrincipled")
    v.inputs["Color"].default_value = (0.62, 0.58, 0.60, 1)
    v.inputs["Anisotropy"].default_value = 0.35
    tc, t, r = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeTexNoise"), n.new("ShaderNodeValToRGB")
    t.inputs["Scale"].default_value, t.inputs["Detail"].default_value = 0.75, 5
    r.color_ramp.elements[0].position, r.color_ramp.elements[1].position = 0.36, 0.80
    r.color_ramp.elements[1].color = (0.55, 0.55, 0.55, 1)
    li.new(tc.outputs["Object"], t.inputs["Vector"])
    li.new(t.outputs["Fac"], r.inputs["Fac"])
    sep, hal, szor = n.new("ShaderNodeSeparateXYZ"), n.new("ShaderNodeMapRange"), n.new("ShaderNodeMath")
    hal.inputs["To Min"].default_value, hal.inputs["To Max"].default_value = 1.0, 0.0
    hal.interpolation_type = "SMOOTHSTEP"
    szor.operation = "MULTIPLY"
    li.new(tc.outputs["Generated"], sep.inputs[0])
    li.new(sep.outputs["Z"], hal.inputs["Value"])
    li.new(r.outputs["Color"], szor.inputs[0])
    li.new(hal.outputs["Result"], szor.inputs[1])
    li.new(szor.outputs[0], v.inputs["Density"])
    li.new(v.outputs[0], ki.inputs["Volume"])
    V, F, k = [], [], 14
    for i in range(12):
        u = i / 11
        cx, cz, R = x + 8.5 * u**1.5, z + 8.4 * u, 0.42 + 2.4 * u
        for j in range(k):
            a = 2 * math.pi * j / k
            V.append((cx + R * math.cos(a), y + R * math.sin(a), cz + 0.5 * u * math.sin(3 * a)))
    F = [(i * k + j, i * k + (j + 1) % k, (i + 1) * k + (j + 1) % k, (i + 1) * k + j) for i in range(11) for j in range(k)]
    F += [tuple(reversed(range(k))), tuple(range(11 * k, 12 * k))]
    halo("fust", V, F, m)


def hid(x1, x2, zp, M, y=0.0, sz=3.8):
    """Ötíves kőhíd, a középső ív fölött kapuőrház. zp a pálya szintje."""
    k, db = (x1 + x2) / 2, 5
    pil = 1.35
    ny = (x2 - x1 - (db + 1) * pil) / db
    K = [[(x1, -1.5), (x1, zp), (x2, zp), (x2, -1.5)]]
    for i in range(db):
        c = x1 + pil + ny / 2 + i * (ny + pil)
        r = ny / 2
        K.append(
            [
                (c + r, -1.0),
                (c + r, zp - 1.2 - r * 0.92),
                *[(c + r * math.cos(math.pi * q / 18), zp - 1.2 - r * 0.92 + r * 0.92 * math.sin(math.pi * q / 18)) for q in range(1, 18)],
                (c - r, zp - 1.2 - r * 0.92),
                (c - r, -1.0),
            ]
        )
    lap("hid", K, sz, M["ko"], (0, y, 0), el=0.03)
    for i in range(db + 1):  # jégtörő pillérek
        c = x1 + pil / 2 + i * (ny + pil)
        for s in (-1, 1):
            csonka(c, y + s * (sz / 2 + 0.35), -1.5, pil * 0.95, 1.1, pil * 0.8, 0.5, zp - 0.2, M["ko2"])
    for s in (-1, 1):
        kocka(k, y + s * (sz / 2 - 0.05), zp, x2 - x1, 0.42, 0.62, M["ko"], 0.03)
        n = int((x2 - x1) / 1.05)
        for i in range(n):
            x = x1 + (i + 0.5) * (x2 - x1) / n
            if abs(x - k) > 3.9:
                kocka(x, y + s * (sz / 2 - 0.05), zp + 0.62, 0.58, 0.42, 0.42, M["ko"], 0.03)
    # kapuőrház: a kocsiút a híd irányában megy át alatta
    b, m, d = 6.6, 10.4, 5.8
    for s in (-1, 1):
        kocka(k + s * (ny + pil) / 2, y, -1.5, pil + 0.25, d, zp + 0.7, M["ko2"], 0.05)
    for i in range(7):
        for s in (-1, 1):
            csonka(k + (i - 3) * b / 6.4, y + s * (d / 2 - 0.35), zp - 1.5, 0.42, 0.2, 0.42, 0.9, 0.75, M["ko2"])
    lap("torony", [[(-d / 2, -0.8), (-d / 2, m), (d / 2, m), (d / 2, -0.8)], list(reversed(boltiv(0, 0.05, 2.7, 4.3)))], b, M["ko"], (k, y, zp), (math.pi / 2, 0, math.pi / 2), 0.04)
    kocka(k, y, zp + m, b + 0.9, d + 0.9, 0.5, M["ko2"], 0.05)
    for i in range(8):
        x = k - b / 2 - 0.1 + i * (b + 0.2) / 7
        for s in (-1, 1):
            kocka(x, y + s * (d / 2 + 0.2), zp + m + 0.5, 0.62, 0.42, 0.7, M["ko2"], 0.03)
    for i in range(1, 6):
        for s in (-1, 1):
            kocka(k + s * (b / 2 + 0.2), y - d / 2 + i * d / 6, zp + m + 0.5, 0.42, 0.55, 0.7, M["ko2"], 0.03)
    csonka(k, y, zp + m + 0.5, b - 0.6, d - 0.6, 3.0, 0.5, 4.2, M["cserep"])
    for s in (-1, 1):
        henger(k + s * 1.45, y, zp + m + 4.6, 0.06, 1.6, M["vas"], 0.02, 8)
        gomb(k + s * 1.45, y, zp + m + 5.6, 0.13, M["ablak"], n=2)
    # a hat ablak: világító egy, sötét nulla
    for i in range(6):
        x = k + (i - 2.5) * 0.98
        v = SZAM >> (5 - i) & 1
        P = boltiv(x, 0, 0.56, 1.7)
        halo("ablak", [(p, y - d / 2 - 0.05, zp + 6.6 + q) for p, q in P], [tuple(range(len(P)))], M["ablak"] if v else M["sotet"])
        rudak("keret", [[(p, y - d / 2 - 0.08, zp + 6.6 + q) for p, q in boltiv(x, 0, 0.70, 1.8)]], 0.07, M["ko2"])
        if v:
            pont(x, y - d / 2 - 0.9, zp + 7.4, 60, (1, 0.62, 0.22), 0.2, False)
    kocka(k, y - d / 2 - 0.1, zp + 6.15, b * 0.95, 0.35, 0.22, M["ko2"], 0.03)
    kocka(k, y - d / 2 - 0.1, zp + 4.9, b + 0.1, 0.25, 0.2, M["ko2"], 0.03)
    # félig leeresztett rostély mindkét oldalon, a boltívben lámpa
    for s in (-1, 1):
        x = k + s * (b / 2 - 0.35)
        R = [[(x, y + q, zp + 1.75), (x, y + q, zp + 4.4)] for q in (-1.05, -0.7, -0.35, 0, 0.35, 0.7, 1.05)]
        R += [[(x, y - 1.3, zp + q), (x, y + 1.3, zp + q)] for q in (2.1, 2.7, 3.3, 3.9)]
        rudak("rostely", R, 0.055, M["vas"])
    pont(k, y, zp + 3.6, 170, (1, 0.58, 0.22), 0.25)
    for s in (-1, 1):
        x = k + s * (b / 2 + 0.55)
        gomb(x, y - 1.75, zp + 3.4, 0.2, M["ablak"], n=2)
        pont(x, y - 1.95, zp + 3.4, 55, (1, 0.6, 0.24), 0.2)


def ember(x, y, z, M):
    """Lámpás alak a kapu előtt."""
    csonka(x, y, z, 0.62, 0.5, 0.42, 0.34, 1.35, M["ember"])
    gomb(x, y, z + 1.6, 0.2, M["ember"], n=2)
    rudak("kar", [[(x + 0.1, y - 0.1, z + 1.2), (x + 0.62, y - 0.3, z + 1.05)]], 0.05, M["ember"])
    gomb(x + 0.66, y - 0.32, z + 0.85, 0.14, M["ablak"], 1, 1, 1.3, 2)
    pont(x + 0.75, y - 0.45, z + 0.85, 26, (1, 0.66, 0.28), 0.12)


def tenger(durva=0.07, hull=0.5):
    m = bpy.data.materials.new("viz")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (0.006, 0.022, 0.034, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["IOR"].default_value = 1.33
    tc, ossz = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeMath")
    for i, (sk, ny, e) in enumerate(((0.22, (1, 2.6, 1), 1.0), (1.1, (1, 2.0, 1), 0.35))):
        mp, t, sz = n.new("ShaderNodeMapping"), n.new("ShaderNodeTexNoise"), n.new("ShaderNodeMath")
        mp.inputs["Scale"].default_value = ny
        t.inputs["Scale"].default_value, t.inputs["Detail"].default_value = sk, 4
        sz.operation, sz.inputs[1].default_value = "MULTIPLY", e
        li.new(tc.outputs["Object"], mp.inputs[0])
        li.new(mp.outputs[0], t.inputs["Vector"])
        li.new(t.outputs["Fac"], sz.inputs[0])
        li.new(sz.outputs[0], ossz.inputs[i])
    bu = n.new("ShaderNodeBump")
    bu.inputs["Strength"].default_value, bu.inputs["Distance"].default_value = hull, 0.5
    li.new(ossz.outputs[0], bu.inputs["Height"])
    li.new(bu.outputs["Normal"], b.inputs["Normal"])
    halo("tenger", [(-60000, -60000, 0), (60000, -60000, 0), (60000, 60000, 0), (-60000, 60000, 0)], [(0, 1, 2, 3)], m)


def szin(h):
    """sRGB hatjegyű szín lineáris értékekben."""
    c = [int(h[i : i + 2], 16) / 255 for i in (1, 3, 5)]
    return tuple(x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c)


def szigetvilag():
    M = anyagok()
    zp = 4.6
    sziget(-22.0, 1.0, 14.0, 10.0, 4.2, 1)
    sziget(22.0, 1.0, 13.5, 10.0, 4.2, 2)
    uveghaz(-22.2, 1.0, 4.2, M)
    kx, ky, kz = vashaz(22.6, 1.0, 4.2, M)
    hid(-12.6, 12.8, zp, M)
    ember(-5.4, -0.6, zp, M)
    fust(kx, ky, kz)
    # lépcső és ösvény a két parton
    for x0, s in ((-12.4, -1), (12.6, 1)):
        kocka(x0 + s * 1.3, 0, zp - 0.75, 3.2, 3.4, 0.7, M["ko2"], 0.05)
    for _ in range(26):
        for s in (-1, 1):
            a = rnd.uniform(0, 6.28)
            x, y = 22 * s + 13.6 * math.cos(a) * rnd.uniform(0.9, 1.15), 1 + 9.6 * math.sin(a) * rnd.uniform(0.9, 1.15)
            gomb(x, y, rnd.uniform(-0.2, 0.25), rnd.uniform(0.25, 0.9), bpy.data.materials["szikla"], 1, rnd.uniform(0.7, 1.2), rnd.uniform(0.5, 0.9), 2)
    return M


# ---------- jelenetek ----------
def alkony(w, mm, fel, old=0.0):
    s = uj(w, 2460, 144)
    szigetvilag()
    tenger(0.06, 0.42)
    eg([(0.0, szin("#f0a064")), (0.045, szin("#c9786a")), (0.11, szin("#6f6f8e")), (0.22, szin("#2f527d")), (0.42, szin("#17305a")), (1.0, szin("#0b1730"))], 0.95)
    nap(-38, 7, 0.7, (1.0, 0.62, 0.38), 6)
    nap(190, 32, 0.95, (0.60, 0.74, 1.0), 25)
    kamera((-52.0, -56.0, 15.0), (-3.0, 0, 9.0), mm, fel=fel, old=old)
    s.view_settings.exposure = 0.45


def boritokep():
    """Alkonyat után: a két ház, a híd és a kapu, a kamera a tenger fölött, az üvegház felől."""
    alkony(1760, 45.0, 0.14)


def hatkep():
    """A gerinc és a hátlap: a borítókép folytatása balra, ugyanazzal a nézőponttal, eltolt lencsével."""
    alkony(2200, 45.0 * 0.8, 0.14 * 0.8, -(1760 + 2200) / 2 / 2200)


def cimkep():
    """Hajnal, a vasház felől nézve: a híd az üvegházhoz visz."""
    s = uj(1760, 2460, 144)
    szigetvilag()
    tenger(0.05, 0.35)
    eg([(0.0, szin("#ffd9a8")), (0.05, szin("#f3b48c")), (0.14, szin("#c79aa2")), (0.28, szin("#8ba0bd")), (0.55, szin("#5b82ad")), (1.0, szin("#33608f"))], 0.9)
    nap(212, 13, 2.4, (1.0, 0.70, 0.45), 2)
    nap(100, 45, 0.3, (0.6, 0.75, 1.0), 25)
    kamera((50.0, -50.0, 12.5), (4.6, 0, 8.6), 43.5, fel=0.06)
    s.view_settings.exposure = 0.0


J = {"boritokep": boritokep, "hatkep": hatkep, "cimkep": cimkep}

if __name__ == "__main__":
    for nev in [a for a in ARG if not a.startswith("--")] or J:
        J[nev]()
        bpy.context.scene.render.filepath = f"{KI}/{nev}{'_proba' if GYORS else ''}.jpg"
        bpy.ops.render.render(write_still=True)
        print("KESZ", nev)
