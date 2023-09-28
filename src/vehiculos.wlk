//agregar metodo puedeCompetir(ciudad)){

object alambiqueVeloz {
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

//probado anda perfecto
object antiguallaBlindada{
	//agregue nombres aleatorios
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
		self.bajarGangster()
	}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
	method puedeDesplazarse() = true
}

//por ahora queda asi despues ver que agregar
object laTramposa{
	method esRapido() = true
	
	method puedeDesplazarse() = true
	
	method viajar(){}
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(self)
	}
	
	//no entendi bien que hacer aca, no se si hace falta hacer este metodo
	method perjudicarCorredor(corredor){}
}

object naveDelProfe{
	const formas = [alambiqueVeloz,espantoMovil,antiguallaBlindada,laTramposa]
	
	var formaActual = alambiqueVeloz
	
	//le pasa por parametro el numero del vehiculo al que se quiere transformar (se podria cambiar fijarse)	
	method cambiarDeForma(indice){
		formaActual = formas.get(indice)		
	}
	
	method esRapido() = formaActual.esRapido()
	
	method puedeDesplazarse() = formaActual.esRapido()
	
	method viajar() = formaActual.viajar()
	
	method puedeCompetir(ciudad){
		return ciudad.puedeViajarCon(formaActual)
	}
}
