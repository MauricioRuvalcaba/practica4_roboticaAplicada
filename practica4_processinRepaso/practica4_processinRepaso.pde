// Dirección IP del ESP32 (servidor WiFi)
 //192.168.1.107

import processing.net.*; // Importa la librería para comunicación en red (WiFi/TCP)

Client cliente;              // Variable para el cliente TCP
BufferedReader leer;         // Variable (no utilizada en este código)
String dato ="";             // Almacena el dato recibido del ESP32
int r = 255;                 // Variables para color (no usadas aquí)
int g = 255;
int b = 255;
ArrayList<Float> gra = new ArrayList<Float>(); // Lista para guardar los valores recibidos y graficarlos

void setup(){
  size(800,600); // Tamaño de la ventana
  try {
    // Intenta conectarse al ESP32 en la IP y puerto especificados
    cliente = new Client(this, "192.168.1.107", 12345);
    println("Conectado a la esp32"); // Mensaje si conecta bien
  } catch(Exception e) {
    println("Error en la conexion"); // Mensaje si hay error de conexión
  }
}

void draw(){
 //cliente.write("hola\n"); // Puedes usar esto si quieres enviar datos al ESP32

  background(255); // Fondo blanco
  textSize(40);
  fill(0,0,0);
  text("Grafica WiFi",15,35); // Título

  int ancho = 50;      // Ancho de cada barra
  int espacio = 70;    // Espacio entre barras
  int base = 300;      // Base (línea donde empiezan las barras)
  int x = 0;           // Posición inicial en X

  // Si hay datos disponibles del ESP32
  if(cliente.available()> 0){
    String mens = cliente.readStringUntil('\n'); // Lee una línea del ESP32
    if(mens != null){
      dato = mens.trim();            // Limpia espacios extra
      gra.add(float(dato));          // Agrega el valor recibido a la lista
      if(gra.size() > 15){           // Si hay más de 15 datos, elimina el más antiguo
        gra.remove(0);
      }
    } 
  }

  // Dibuja la gráfica de barras
  for (int i = 0; i < gra.size(); i++) {
    float y = gra.get(i); // Valor actual
    stroke(255);          // Borde blanco para barras
    fill(0,0,255);        // Color azul para barras
    rect(x,base - y,ancho,y); // Dibuja la barra
    textSize(18);
    fill(255,0,0);        // Texto rojo para el valor
    text(y,x + ancho/2,base -y - 20); // Escribe el valor arriba de la barra
    x += espacio;         // Avanza la posición X para la siguiente barra
  }
}
