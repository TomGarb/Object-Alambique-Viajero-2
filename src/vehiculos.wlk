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
	
	var velocidad
	
	var ruedasPinchadas = 0
	
	method esRapido() = false
	
	method velocidad()=100
	method velocidad(nueva){
		velocidad=nueva
	}
	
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
		return self.velocidad()
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
	method puedeDesplazarse() = true
}

//por ahora queda asi despues ver que agregar
object laTramposa{
	
	var velocidad=100
	
	const rivales =[]

	method velocidad(){
		self.rivales()
		velocidad+=(rivales.max({ vehiculo => vehiculo.velocidad()}))
		return velocidad	
	}
	
	method rivales(){
		rivales.clear()
		rivales.addAll(centroDeInscripcion.inscriptos().filter({vehiculo => vehiculo!=self}))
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
	
	//le pasa por parametro el numero del vehiculo al que se quiere transformar (se podria cambiar fijarse)	
	method cambiarDeForma(indice){
		formaActual = formas.get(indice)		
	}
	
	method velocidad() = formaActual.velocidad()
	
	method puedeDesplazarse() = formaActual.esRapido()
	
	method viajar() = formaActual.viajar()
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(formaActual)
	}
}
