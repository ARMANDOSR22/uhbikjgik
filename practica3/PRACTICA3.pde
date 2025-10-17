import processing.serial.*;

Serial puerto;
String dato ="";
String h ="",t="",tf="";
int tope=15;
ArrayList<Float> temperatura = new ArrayList<Float>();
ArrayList<Float> humedad = new ArrayList<Float>();
ArrayList<Float> tF2 = new ArrayList<Float>();
void setup(){
size(800,600);
//print(puerto.list());
puerto = new Serial(this,"COM15",115200);//SALIDA OUTPUT
puerto.bufferUntil('\n');

}

void draw(){
background(255,255,255);
//tabla  de datos lado izquierdo
for(int x =1; x<humedad.size();x++){
fill(0);
textSize(14);
text("Humedad:",50,15);
text(humedad.get(x),50,x*35);
text("Temperatura Cº:",150,15);
text(temperatura.get(x),150,x*35);
text("temperatura ºF:",270,15);
text(tF2.get(x),270,x*35);

}

//grafica de temperatura lado derecho
stroke(0);
line(410,550,700,550);
line(410,100,420,552);
if (temperatura.size()>1){
stroke(255,0,0);
noFill();
beginShape();
for(int i= 0; i<temperatura.size();i++){
  fill(0);
  textSize(14);
  text("temperatura:",430,225);
  text(temperatura.get(i),430,240);
float t = temperatura.get(i);
float y = map (t,0,50,550,100);
float x = map(i,0,tope,430,770);
vertex(x,y);
}
endShape();

}

}

void serialEvent(Serial puerto){
dato = puerto.readStringUntil('\n');
if (dato !=null){
dato = trim(dato);//Eliminar espacios en blanco 
println(dato);
String[]val= dato.split("-");
h=val[0];
t=val[1];
tf=val[2];
humedad.add(float(h));
temperatura.add(float(t));
tF2.add(float(tf));
if(humedad.size()>tope){
humedad.remove(0);
temperatura.remove(0);
tF2.remove(0);
}

}else {
print ("sin datos");
}
} 
