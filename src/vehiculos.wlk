import carrera.*

object alambiqueVeloz {
	
	var property velocidad=50
	var combustible = 100
	const capacidadTanque = 100
	
	method tieneTanqueLleno() = combustible == capacidadTanque
	
	method puedeDesplazarse() = self.tieneTanqueLleno()
	
	method esRapido() = combustible > capacidadTanque/2
	
	method viajar(){
		combustible -= 10
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
}

object espantoMovil{ 
	
	var property velocidad=100
	
	var ruedasPinchadas = 0
	
	method esRapido() = false
	
	method puedeDesplazarse() = ruedasPinchadas < 4
	
	method viajar(){
		ruedasPinchadas = ruedasPinchadas + 1
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
}


object antiguallaBlindada{

	var gangsters = ["alcapone","frank","luciano","vito","joe","carlo","tito"]
	
	method gangsters()= gangsters
	
	method subirGangster(gangster){
		gangsters = gangsters + [gangster]
	}
	method bajarGangster(){
		gangsters = gangsters.drop(1)
	}
	
	method velocidad() = gangsters.sum({gangster=>gangster.size()})	
	
	method esRapido() = self.velocidad() > 50
	
	method viajar(){
		//no especifica que hacer, inventamos
		self.bajarGangster()
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
	method puedeDesplazarse() = false
}

object laTramposa{
	var velocidad
		
	const rivales =[]

	method velocidad(){
		rivales.clear()
		rivales.addAll(centroDeInscripcion.inscriptos().filter({vehiculo => vehiculo!=self}))
		velocidad = (rivales.max({ vehiculo => vehiculo.velocidad()})).velocidad() +10
		return velocidad 
	}
	
	method puedeDesplazarse() = true
	
	method esRapido()=true
	
	method viajar(){
		
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
	method perjudicarCorredor(){
		velocidad-=10
	}
}

object naveDelProfe{
	const formas = [alambiqueVeloz,espantoMovil,antiguallaBlindada,laTramposa]
	
	var formaActual = alambiqueVeloz
	
	//le pasa por parametro el numero del vehiculo al que se quiere transformar	
	method cambiarDeForma(indice){
		if(!centroDeInscripcion.inscriptos().contains(self)){
			formaActual = formas.get(indice)
		}		
	}
	
	method velocidad() = formaActual.velocidad()
	
	method puedeDesplazarse() = formaActual.esRapido()
	
	method viajar() {
		self.cambiarDeForma(2)	
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(formaActual)
	}
}
