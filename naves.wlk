class Nave {
    var velocidad
    //kms/seg
    var property direccion 
    // respecto del sol, positivo se acerca al sol,negativo se aleja
    var combustible = 10000
    //litros
    method combustible() = combustible 
    method velocidad() = velocidad
    method acelerar(rapidez){
        velocidad = (velocidad + rapidez).max(1)
    }
    method desacelerar(rapidez) {
        velocidad = (velocidad - rapidez).min(100000)
    }
    method irHaciaElSol() {
      direccion = 10
    }
    method escaparDelSol() {
      direccion = -10
    }
    method ponerseParaleloAlSol() {
      direccion = 0
    }
    method acercarseUnPocoAlSol() {
      direccion = (direccion + 1).min(10)
    }
    method alejarseUnPocoDelSol() {
      direccion = (direccion - 1).max(-10)
    }
    method prepararViaje()
}
class Baliza inherits Nave{
    var baliza = "azul"
    method baliza() = baliza
    method cambiarColorDeBaliza(colorNuevo){
      baliza = colorNuevo
    }
    override method prepararViaje() {
      baliza = "verde"
      direccion = 0
      combustible += 30000
      self.acelerar(5000)
    }
}
class Pasajeros inherits Nave {
    const property cantPasajeros
    var comida
    var bebida
    method comida() = comida
    method bebida() = bebida
    method cargarComida(cant) {
      comida = comida + cant
    }
    method descargarComida(cant) {
      comida = (comida - cant).max(0)
    }
    method cargarBebida(cant) {
      bebida = bebida + cant
    }
    method decargarBebida(cant) {
      bebida = (bebida - cant).max(0)
    }
    override method prepararViaje(){
        self.cargarBebida(6 * cantPasajeros)
        self.cargarComida(4 * cantPasajeros)
        self.acercarseUnPocoAlSol()
        combustible += 30000
        self.acelerar(5000)
    }
}
class Combate inherits Nave {
    var visible = true
    method visible() = visible
    method ponerseInvisible() { visible = false }
    method ponerseVisible() { visible = true }
    
    var misilesDesplegados = false
    method misilesDesplegados() = misilesDesplegados
    method desplegarMisiles() { misilesDesplegados = true }
    method replegarMisiles() { misilesDesplegados = false }

    var mensajesEmitidos = 0
    var escueta = true
    var primerMensaje = 0
    var ultimoMensaje = 0
    method mensajesEmitidos() = mensajesEmitidos
    method emitirMensaje(msj) {
      mensajesEmitidos += 1
      ultimoMensaje = msj
      if (msj.length() >= 30){
        escueta = false
      }
      if(mensajesEmitidos == 0){
        primerMensaje = msj
      }
    }
    method primerMensajeEmitido() = primerMensaje
    method ultimoMensajeEmitido() = ultimoMensaje
    override method prepararViaje(){
      visible = true
      misilesDesplegados = false
      self.acelerar(5000)
      self.acelerar(15000)
      self.emitirMensaje("Saliendo en misión")
      combustible += 30000
      
    }
}