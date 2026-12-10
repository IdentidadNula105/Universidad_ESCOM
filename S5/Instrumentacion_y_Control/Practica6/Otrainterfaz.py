"""
Monitor de Distancia y Voltaje - HC-SR04 + Arduino
---------------------------------------------------
Lee por puerto serie las líneas que imprime el Arduino:

    Distancia: 45.32 cm | Voltaje: 2.25 V | Estado: DENTRO (LED ON + BARRIDO SERVO)

y las muestra en una interfaz Tkinter con gráficas en vivo.

Requisitos:
    pip install pyserial

Incluye un "Modo simulación" para probar la interfaz sin Arduino.
"""

import math
import queue
import random
import re
import threading
import time
import tkinter as tk
from collections import deque
from tkinter import ttk, messagebox

try:
    import serial
    import serial.tools.list_ports
except ImportError:  # pyserial no instalado
    serial = None

# ----------------------------------------------------------------------------
# Configuración
# ----------------------------------------------------------------------------
BAUDRATE_DEFECTO = 9600
DIST_MAX_BARRA = 100.0   # Mismo límite que constrain(distancia, 0, 100) del Arduino
VOLT_MAX = 5.0
HISTORIAL = 120          # Muestras visibles en las gráficas

# Paleta (tema oscuro)
BG = "#0f172a"
CARD = "#1e293b"
BORDE = "#334155"
TEXTO = "#e2e8f0"
TEXTO_SUAVE = "#94a3b8"
AZUL = "#38bdf8"
AMARILLO = "#fbbf24"
VERDE = "#22c55e"
ROJO = "#ef4444"

# Ej: "Distancia: 45.32 cm | Voltaje: 2.25 V | Estado: DENTRO (LED ON ...)"
PATRON = re.compile(
    r"Distancia:\s*(-?\d+(?:\.\d+)?)\s*cm\s*\|\s*"
    r"Voltaje:\s*(-?\d+(?:\.\d+)?)\s*V\s*\|\s*"
    r"Estado:\s*(DENTRO|FUERA)",
    re.IGNORECASE,
)


def parsear_linea(linea):
    """Devuelve (distancia, voltaje, estado) o None si la línea no coincide."""
    m = PATRON.search(linea)
    if not m:
        return None
    return float(m.group(1)), float(m.group(2)), m.group(3).upper()


# ----------------------------------------------------------------------------
# Gráfica en vivo (solo Tkinter, sin matplotlib)
# ----------------------------------------------------------------------------
class GraficaVivo(tk.Canvas):
    def __init__(self, master, titulo, unidad, y_max, color, **kw):
        super().__init__(master, bg=CARD, highlightthickness=0, **kw)
        self.titulo = titulo
        self.unidad = unidad
        self.y_max_base = y_max
        self.color = color
        self.datos = deque(maxlen=HISTORIAL)
        self.bind("<Configure>", lambda _e: self.redibujar())

    def agregar(self, valor):
        self.datos.append(valor)
        self.redibujar()

    def limpiar(self):
        self.datos.clear()
        self.redibujar()

    def redibujar(self):
        self.delete("all")
        w, h = self.winfo_width(), self.winfo_height()
        if w < 80 or h < 80:
            return

        izq, der, arr, aba = 48, 14, 30, 14
        ancho, alto = w - izq - der, h - arr - aba

        # Escala vertical (se amplía si hay valores mayores al máximo base)
        y_max = self.y_max_base
        if self.datos and max(self.datos) > y_max:
            y_max = math.ceil(max(self.datos) / 50.0) * 50

        self.create_text(izq, 14, text=f"{self.titulo} ({self.unidad})",
                         fill=TEXTO_SUAVE, anchor="w", font=("Segoe UI", 10, "bold"))

        # Cuadrícula + etiquetas del eje Y
        for i in range(5):
            frac = i / 4
            y = arr + alto - frac * alto
            self.create_line(izq, y, izq + ancho, y, fill=BORDE)
            etiqueta = f"{frac * y_max:.0f}" if y_max >= 10 else f"{frac * y_max:.1f}"
            self.create_text(izq - 6, y, text=etiqueta, fill=TEXTO_SUAVE,
                             anchor="e", font=("Segoe UI", 8))

        # Línea de datos
        n = len(self.datos)
        if n >= 2:
            puntos = []
            for i, v in enumerate(self.datos):
                x = izq + (i / (HISTORIAL - 1)) * ancho
                y = arr + alto - (min(v, y_max) / y_max) * alto
                puntos.extend((x, y))
            self.create_line(*puntos, fill=self.color, width=2, smooth=True)


# ----------------------------------------------------------------------------
# Aplicación principal
# ----------------------------------------------------------------------------
class App(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Monitor HC-SR04 · Distancia y Voltaje")
        self.configure(bg=BG)
        self.geometry("820x720")
        self.minsize(700, 640)

        self.cola = queue.Queue()
        self.hilo = None
        self.detener = threading.Event()
        self.conectado = False
        self.ultima_lectura = None

        self._estilos()
        self._construir_ui()
        self._actualizar_puertos()
        self.after(50, self._procesar_cola)
        self.protocol("WM_DELETE_WINDOW", self._cerrar)

    # ---------------------------------------------------------------- estilos
    def _estilos(self):
        s = ttk.Style(self)
        s.theme_use("clam")
        s.configure("TCombobox", fieldbackground=CARD, background=CARD,
                    foreground=TEXTO, arrowcolor=TEXTO)
        s.configure("TCheckbutton", background=BG, foreground=TEXTO)
        s.map("TCheckbutton", background=[("active", BG)])
        s.configure("Dist.Horizontal.TProgressbar", troughcolor=BORDE,
                    background=AZUL, thickness=14, borderwidth=0)
        s.configure("Volt.Horizontal.TProgressbar", troughcolor=BORDE,
                    background=AMARILLO, thickness=14, borderwidth=0)

    # --------------------------------------------------------------------- UI
    def _construir_ui(self):
        # --- Barra de conexión ---
        barra = tk.Frame(self, bg=BG)
        barra.pack(fill="x", padx=16, pady=(16, 8))

        tk.Label(barra, text="Puerto:", bg=BG, fg=TEXTO).pack(side="left")
        self.cmb_puerto = ttk.Combobox(barra, width=28, state="readonly")
        self.cmb_puerto.pack(side="left", padx=(6, 4))

        tk.Button(barra, text="⟳", command=self._actualizar_puertos, bg=CARD,
                  fg=TEXTO, relief="flat", width=3, cursor="hand2").pack(side="left")

        tk.Label(barra, text="Baudios:", bg=BG, fg=TEXTO).pack(side="left", padx=(12, 0))
        self.cmb_baud = ttk.Combobox(barra, width=8, state="readonly",
                                     values=[9600, 19200, 38400, 57600, 115200])
        self.cmb_baud.set(BAUDRATE_DEFECTO)
        self.cmb_baud.pack(side="left", padx=6)

        self.var_sim = tk.BooleanVar(value=False)
        ttk.Checkbutton(barra, text="Simulación", variable=self.var_sim).pack(side="left", padx=8)

        self.btn_conectar = tk.Button(barra, text="Conectar", command=self._alternar_conexion,
                                      bg=VERDE, fg="#052e16", relief="flat",
                                      font=("Segoe UI", 10, "bold"), padx=14, cursor="hand2")
        self.btn_conectar.pack(side="right")

        # --- Tarjetas de valores ---
        tarjetas = tk.Frame(self, bg=BG)
        tarjetas.pack(fill="x", padx=16, pady=8)
        tarjetas.columnconfigure((0, 1), weight=1, uniform="t")

        self.lbl_dist, self.barra_dist = self._tarjeta(
            tarjetas, 0, "DISTANCIA", "cm", AZUL, "Dist.Horizontal.TProgressbar", DIST_MAX_BARRA)
        self.lbl_volt, self.barra_volt = self._tarjeta(
            tarjetas, 1, "VOLTAJE DE SALIDA", "V", AMARILLO, "Volt.Horizontal.TProgressbar", VOLT_MAX)

        self.lbl_pwm = tk.Label(tarjetas, text="PWM: -- / 255", bg=BG, fg=TEXTO_SUAVE,
                                font=("Segoe UI", 9))
        self.lbl_pwm.grid(row=1, column=1, sticky="e", padx=4, pady=(2, 0))

        # --- Estado del comparador ---
        est = tk.Frame(self, bg=CARD, highlightbackground=BORDE, highlightthickness=1)
        est.pack(fill="x", padx=16, pady=8)

        self.led = tk.Canvas(est, width=26, height=26, bg=CARD, highlightthickness=0)
        self.led.pack(side="left", padx=(16, 8), pady=12)
        self.led_id = self.led.create_oval(3, 3, 23, 23, fill=BORDE, outline="")

        caja = tk.Frame(est, bg=CARD)
        caja.pack(side="left", pady=8)
        tk.Label(caja, text="ESTADO DEL COMPARADOR", bg=CARD, fg=TEXTO_SUAVE,
                 font=("Segoe UI", 8, "bold")).pack(anchor="w")
        self.lbl_estado = tk.Label(caja, text="Sin datos", bg=CARD, fg=TEXTO,
                                   font=("Segoe UI", 14, "bold"))
        self.lbl_estado.pack(anchor="w")
        self.lbl_detalle = tk.Label(caja, text="", bg=CARD, fg=TEXTO_SUAVE,
                                    font=("Segoe UI", 9))
        self.lbl_detalle.pack(anchor="w")

        # --- Gráficas ---
        self.graf_dist = GraficaVivo(self, "Distancia", "cm", 100, AZUL, height=170)
        self.graf_dist.pack(fill="both", expand=True, padx=16, pady=(8, 4))
        self.graf_volt = GraficaVivo(self, "Voltaje", "V", 5, AMARILLO, height=170)
        self.graf_volt.pack(fill="both", expand=True, padx=16, pady=(4, 8))

        # --- Barra de estado inferior ---
        self.lbl_info = tk.Label(self, text="Desconectado", bg=BG, fg=TEXTO_SUAVE,
                                 anchor="w", font=("Segoe UI", 9))
        self.lbl_info.pack(fill="x", padx=16, pady=(0, 10))

    def _tarjeta(self, padre, col, titulo, unidad, color, estilo_barra, maximo):
        marco = tk.Frame(padre, bg=CARD, highlightbackground=BORDE, highlightthickness=1)
        marco.grid(row=0, column=col, sticky="nsew", padx=(0, 8) if col == 0 else (8, 0))

        tk.Label(marco, text=titulo, bg=CARD, fg=TEXTO_SUAVE,
                 font=("Segoe UI", 9, "bold")).pack(anchor="w", padx=16, pady=(12, 0))

        fila = tk.Frame(marco, bg=CARD)
        fila.pack(anchor="w", padx=16)
        lbl = tk.Label(fila, text="--", bg=CARD, fg=color, font=("Segoe UI", 44, "bold"))
        lbl.pack(side="left")
        tk.Label(fila, text=unidad, bg=CARD, fg=TEXTO_SUAVE,
                 font=("Segoe UI", 16)).pack(side="left", padx=(6, 0), pady=(18, 0))

        barra = ttk.Progressbar(marco, style=estilo_barra, maximum=maximo, length=200)
        barra.pack(fill="x", padx=16, pady=(0, 14))
        return lbl, barra

    # ----------------------------------------------------------------- puertos
    def _actualizar_puertos(self):
        if serial is None:
            self.cmb_puerto["values"] = []
            self.lbl_info.config(text="⚠ pyserial no está instalado: pip install pyserial "
                                      "(puedes usar el modo Simulación)")
            return
        puertos = [f"{p.device} - {p.description}" for p in serial.tools.list_ports.comports()]
        self.cmb_puerto["values"] = puertos
        if puertos and not self.cmb_puerto.get():
            self.cmb_puerto.current(0)
        elif not puertos:
            self.cmb_puerto.set("")

    # ---------------------------------------------------------------- conexión
    def _alternar_conexion(self):
        if self.conectado:
            self._desconectar()
        else:
            self._conectar()

    def _conectar(self):
        simulacion = self.var_sim.get()

        if not simulacion:
            if serial is None:
                messagebox.showerror("Falta pyserial",
                                     "Instala pyserial con:\n\npip install pyserial")
                return
            if not self.cmb_puerto.get():
                messagebox.showwarning("Puerto", "Selecciona un puerto serie.")
                return

        self.detener.clear()
        self.graf_dist.limpiar()
        self.graf_volt.limpiar()

        if simulacion:
            objetivo, args = self._hilo_simulacion, ()
            info = "Modo simulación activo"
        else:
            puerto = self.cmb_puerto.get().split(" - ")[0]
            baud = int(self.cmb_baud.get())
            objetivo, args = self._hilo_serial, (puerto, baud)
            info = f"Conectando a {puerto} @ {baud} baudios..."

        self.hilo = threading.Thread(target=objetivo, args=args, daemon=True)
        self.hilo.start()

        self.conectado = True
        self.btn_conectar.config(text="Desconectar", bg=ROJO, fg="white")
        self.lbl_info.config(text=info)

    def _desconectar(self):
        self.detener.set()
        if self.hilo:
            self.hilo.join(timeout=1.5)
        self.hilo = None
        self.conectado = False
        self.btn_conectar.config(text="Conectar", bg=VERDE, fg="#052e16")
        self.lbl_info.config(text="Desconectado")
        self._mostrar_estado(None)

    # ------------------------------------------------------------------ hilos
    def _hilo_serial(self, puerto, baud):
        try:
            ser = serial.Serial(puerto, baud, timeout=1)
        except Exception as e:
            self.cola.put(("error", f"No se pudo abrir {puerto}: {e}"))
            return

        time.sleep(2)  # El Arduino se reinicia al abrir el puerto
        ser.reset_input_buffer()
        self.cola.put(("info", f"Conectado a {puerto} @ {baud} baudios"))

        try:
            while not self.detener.is_set():
                linea = ser.readline().decode("utf-8", errors="ignore").strip()
                if not linea:
                    continue
                datos = parsear_linea(linea)
                if datos:
                    self.cola.put(("dato", datos))
        except Exception as e:
            self.cola.put(("error", f"Error de lectura: {e}"))
        finally:
            try:
                ser.close()
            except Exception:
                pass

    def _hilo_simulacion(self):
        """Replica la lógica del Arduino con una distancia simulada."""
        t = 0.0
        while not self.detener.is_set():
            dist = 60 + 55 * math.sin(t) + random.uniform(-1.5, 1.5)
            dist = max(2.0, dist)
            limitada = min(max(dist, 0), 100)
            pwm = int(limitada * 255 / 100)
            volt = pwm * 5.0 / 255.0
            estado = "DENTRO" if dist < 50 else "FUERA"  # umbral ficticio
            self.cola.put(("dato", (round(dist, 2), round(volt, 2), estado)))
            t += 0.12
            time.sleep(0.1)

    # ------------------------------------------------------ actualizar interfaz
    def _procesar_cola(self):
        try:
            while True:
                tipo, contenido = self.cola.get_nowait()
                if tipo == "dato":
                    self._mostrar_dato(*contenido)
                elif tipo == "info":
                    self.lbl_info.config(text=contenido)
                elif tipo == "error":
                    self._desconectar()
                    self.lbl_info.config(text=contenido)
                    messagebox.showerror("Error", contenido)
        except queue.Empty:
            pass
        self.after(50, self._procesar_cola)

    def _mostrar_dato(self, distancia, voltaje, estado):
        self.lbl_dist.config(text=f"{distancia:.1f}")
        self.lbl_volt.config(text=f"{voltaje:.2f}")
        self.barra_dist["value"] = min(distancia, DIST_MAX_BARRA)
        self.barra_volt["value"] = voltaje
        self.lbl_pwm.config(text=f"PWM: {round(voltaje * 255 / 5.0)} / 255")

        self.graf_dist.agregar(distancia)
        self.graf_volt.agregar(voltaje)
        self._mostrar_estado(estado)

        self.ultima_lectura = time.strftime("%H:%M:%S")
        if distancia > DIST_MAX_BARRA:
            self.lbl_info.config(
                text=f"Última lectura: {self.ultima_lectura} · "
                     f"Distancia > {DIST_MAX_BARRA:.0f} cm: el voltaje se satura en {VOLT_MAX:.0f} V")
        else:
            self.lbl_info.config(text=f"Última lectura: {self.ultima_lectura}")

    def _mostrar_estado(self, estado):
        if estado == "DENTRO":
            self.led.itemconfig(self.led_id, fill=VERDE)
            self.lbl_estado.config(text="DENTRO", fg=VERDE)
            self.lbl_detalle.config(text="LED encendido · Servo en barrido")
        elif estado == "FUERA":
            self.led.itemconfig(self.led_id, fill=ROJO)
            self.lbl_estado.config(text="FUERA", fg=ROJO)
            self.lbl_detalle.config(text="LED apagado · Servo detenido en 0°")
        else:
            self.led.itemconfig(self.led_id, fill=BORDE)
            self.lbl_estado.config(text="Sin datos", fg=TEXTO)
            self.lbl_detalle.config(text="")

    def _cerrar(self):
        self.detener.set()
        self.destroy()


if __name__ == "__main__":
    App().mainloop()