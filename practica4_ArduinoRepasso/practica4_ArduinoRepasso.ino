#include<WiFi.h>

// Datos de la red WiFi a la que se va a conectar el ESP32
/*const char* ssid = "informatica7";
const char* password = "Info_@@7";*/
const char* ssid = "WIZNET 150-293";     // Nombre de la red WiFi
const char* password = "delarosa22";     // Contraseña de la red WiFi

WiFiServer serve(12345); // Crea un servidor WiFi en el puerto 12345
WiFiClient cliente;      // Variable para manejar el cliente conectado

void setup() {
  // Esta función se ejecuta una sola vez al inicio

  Serial.begin(115200); // Inicializa la comunicación serial para depuración

  WiFi.begin(ssid,password); // Inicia la conexión WiFi

  // Espera hasta que el ESP32 se conecte a la red WiFi
  while(WiFi.status() != WL_CONNECTED){
    delay(1000); // Espera 1 segundo
    Serial.println("Conectandose....."); // Mensaje de intento de conexión
  }

  Serial.println("cliente conectado");        // Mensaje cuando ya está conectado
  Serial.println(WiFi.localIP());             // Muestra la dirección IP local del ESP32
  serve.begin();                             // Inicia el servidor en el puerto definido
}

void loop() {
  // Esta función se repite continuamente

  // Genera tres números aleatorios para simular valores (pueden ser usados para RGB, por ejemplo)
  int r = random(0,255);
  int g = random(0,255);
  int b = random(0,255);

  // Si no hay cliente conectado, espera a que se conecte uno
  if(!cliente || !cliente.connected() ){
    cliente = serve.available();
  }

  // Envía el valor 'r' al cliente conectado
  cliente.println(r);

  // Muestra el valor enviado en el monitor serial
  Serial.println(r);

  delay(500); // Espera medio segundo antes de repetir el ciclo
}