#include <WiFi.h>
#include <PubSubClient.h>

const char* WIFI_SSID = "CasaDiego";
const char* WIFI_PASS = "claveDeEjemploWifi";
const char* MQTT_HOST = "192.168.1.50";

WiFiClient red;
PubSubClient mqtt(red);

float leerCO2();  // implementada en sensor.cpp

void setup() {
  Serial.begin(115200);
  WiFi.begin(WIFI_SSID, WIFI_PASS);
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
  }
  mqtt.setServer(MQTT_HOST, 1883);
  mqtt.connect("calidad-aire");
}

void loop() {
  float co2 = leerCO2();
  char texto[16];
  snprintf(texto, sizeof(texto), "%.0f", co2);
  mqtt.publish("casa/salon/co2", texto);
  delay(60000);
}
