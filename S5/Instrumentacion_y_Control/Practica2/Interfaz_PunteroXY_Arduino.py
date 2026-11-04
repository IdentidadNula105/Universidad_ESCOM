import pygame
import serial
import random
import sys

# 1. Configuración del puerto serial
# CAMBIA 'COM3' POR EL PUERTO QUE USA TU ARDUINO
puerto = 'COM8' 
baudios = 9600


try:
    arduino = serial.Serial(puerto, baudios, timeout=0.1)
except Exception as e:
    print(f"Error al conectar con Arduino en {puerto}: {e}")
    sys.exit()

# 2. Configuración de Pygame
pygame.init()
ANCHO, ALTO = 800, 600
pantalla = pygame.display.set_mode((ANCHO, ALTO))
pygame.display.set_caption("Cursor Arduino 2D")
reloj = pygame.time.Clock()

# Colores (R, G, B)
ROJO = (255, 50, 50)
VERDE = (0, 206, 200)
FONDO = (30, 30, 30)

# Variables de posición iniciales (al centro)
cursor_x, cursor_y = ANCHO // 2, ALTO // 2

# Meta aleatoria
#meta_x, meta_y = random.uniform(0.0,800.0), random.uniform(0.0, 600.0)

# 3. Bucle principal
corriendo = True
while corriendo:
    # Revisar si se cerró la ventana
    for evento in pygame.event.get():
        if evento.type == pygame.QUIT:
            corriendo = False
    
    # Leer datos del puerto serial
    if arduino.in_waiting > 0:
        cadena = arduino.readline().decode('utf-8', errors='ignore').strip()
        
        # Se espera formato "X,Y"
        if "," in cadena:
            datos = cadena.split(',')
            print(cadena)
            # Validar que llegaron ambos datos y son números
            if len(datos) == 2 and datos[0].isdigit() and datos[1].isdigit():
                val_x = int(datos[0])
                val_y = int(datos[1])
                
                # Mapear los valores del Arduino (0 a 1023) a la resolución (ANCHO y ALTO)
                cursor_x = int(((1023.0 - val_x) / 1023.0) * ANCHO)
                cursor_y = int((val_y / 1023.0) * ALTO)
    # Si llega al punto (un aproximado de 2 puntos más o menos)
    
    #if ((cursor_x <= meta_x+2 and cursor_x >= meta_x-2) and (cursor_y <= meta_y+2 and cursor_y >= meta_y-2)):
        #pass

    # Dibujar la interfaz
    pantalla.fill(FONDO) # Limpiar el rastro anterior
    
    pygame.draw.circle(pantalla, ROJO, (cursor_x, cursor_y), 15) # Dibujar el cursor
    #pygame.draw.circle(pantalla, VERDE, (meta_x, meta_y), 15)
    pygame.display.flip() # Actualizar la pantalla
    reloj.tick(60) # Limitar a 60 fotogramas por segundo

# Cerrar puertos y programa al salir
arduino.close()
pygame.quit()