import tkinter as tk
import serial

class TermometroApp:
    def __init__(self, root, puerto='COM8', baudrate=9600):
        self.root = root
        self.root.title("Termómetro 0°C a 100°C")
        self.root.geometry("300x480")
        self.root.resizable(False, False)
        self.root.configure(bg="#eee9e9")

        # Lienzo (Canvas) para dibujar el termómetro
        self.canvas = tk.Canvas(root, width=300, height=350, bg="#eee9e9", highlightthickness=0)
        self.canvas.pack(pady=10)

        # Dibujo del contorno (vidrio del termómetro)
        self.canvas.create_rectangle(129, 47, 169, 277, outline="gray", width=3)
        self.canvas.create_oval(115, 270, 185, 340, outline="gray", width=3)

        # Elementos dinámicos (líquido interior)
        self.bulb_fill = self.canvas.create_oval(118, 273, 182, 337, fill="lightblue", outline="")
        self.tube_fill = self.canvas.create_rectangle(133, 280, 167, 280, fill="lightblue", outline="")

        # Etiquetas (Marcas de temperatura)
        self.canvas.create_text(105, 50, text="100°C", fill="gray")
        self.canvas.create_text(105, 96, text="80°C", fill="gray")
        self.canvas.create_text(105, 142, text="60°C", fill="gray")
        self.canvas.create_text(105, 188, text="40°C", fill="gray")
        self.canvas.create_text(105, 234, text="20°C", fill="gray")
        self.canvas.create_text(105, 280, text="0°C", fill="gray")

        # Etiqueta de información dinámica
        self.info_label = tk.Label(root, text="Conectando...", fg="gray", bg="#828282", font=("Arial", 12, "bold"))
        self.info_label.pack(pady=20)

        # Conexión Serial
        try:
            self.arduino = serial.Serial(puerto, baudrate, timeout=1)
        except serial.SerialException:
            self.info_label.config(text=f"Error: ARDUINO no conectado \nRevisa el puerto {puerto}", fg="red")
            self.arduino = None

        # Iniciar el bucle de lectura serial
        self.leer_serial()

    def leer_serial(self):
        if self.arduino and self.arduino.in_waiting > 0:
            try:
                # Leer línea del puerto serial, decodificar y quitar espacios/saltos de línea
                linea = self.arduino.readline().decode('utf-8').strip()
                
                # Validar que sea un número
                if linea.isdigit():
                    valor_raw = int(linea)
                    # Limitar el valor entre 0 y 1024 por seguridad
                    valor_raw = max(0, min(1024, valor_raw)) 
                    self.actualizar(valor_raw)
            except Exception as e:
                pass # Ignorar errores de lectura corrupta temporal

        # Tkinter ejecuta esta función de nuevo después de 50 milisegundos (Evita que la ventana se congele)
        self.root.after(50, self.leer_serial)

    def actualizar(self, valor_raw):
        # Mapear el valor a temperatura (0 - 100)
        print(valor_raw)
        temp = (valor_raw / 1024) * 100

        # Determinar el color
        if temp < 20:
            color = "blue"
        elif temp < 40:
            color = "lightblue"
        elif temp < 70:
            color = "yellow"
        else:
            color = "red"

        # Actualizar texto
        self.info_label.config(text=f"Temp: {temp:.1f} °C", fg=color)

        # Actualizar colores en el lienzo
        self.canvas.itemconfig(self.bulb_fill, fill=color)
        self.canvas.itemconfig(self.tube_fill, fill=color)
        

        # Actualizar altura del líquido
        y_top = 280 - (temp / 100.0) * (280 - 50)
        self.canvas.coords(self.tube_fill, 133, y_top, 167, 280)

if __name__ == "__main__":
    root = tk.Tk()
    # Cambia 'COM3' por el puerto de tu Arduino
    app = TermometroApp(root, puerto='COM8') 
    root.mainloop()