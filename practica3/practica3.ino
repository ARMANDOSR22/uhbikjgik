#include "BluetoothSerial.h"
#include <DHT.h>
#define pin 32
BluetoothSerial conexion;

#define DHTTYPE DHT11 // componente que usamos el de temperatura

DHT dht(pin, DHTTYPE);
String cad = ""; //para bluettoth

void setup() {

  Serial.begin(115200);
  conexion.begin("ESPFransuacaradeperro");
  dht.begin();

}

void loop() {
  delay(3000);
  float h = dht.readHumidity();
  float t = dht.readTemperature();
  float tf = dht.readTemperature(true);

  Serial.print("Humedad: ");
  Serial.print(h);
  Serial.println(" % ");

  Serial.print("Temperatura en °C: ");
  Serial.print(t);
  Serial.println(" °C ");

  Serial.print("Temperatura en °F: ");
  Serial.print(tf);
  Serial.println(" °F ");

  cad = String (h)+"-"+String(t)+"-"+String(tf);  //para bluettoth

  conexion.println(cad);
   delay(500);

}