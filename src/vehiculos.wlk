import carrera.*

object alambiqueVeloz {
	
	var velocidad
	var combustible = 100
	const capacidadTanque = 100
	
	method tieneTanqueLleno() = combustible == capacidadTanque
	
	method puedeDesplazarse() = self.tieneTanqueLleno()
	
	method esRapido() = combustible > capacidadTanque/2
	
	method viajar(){
		combustible -= 10
	}
	
	method velocidad()=50
	
	method velocidad(nueva){
		velocidad=nueva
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
	
	var velocidad

	method velocidad(){
		velocidad+=(centroDeInscripcion.inscriptos().max({ vehiculo => vehiculo.velocidad()}))
		velocidad+=100	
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
