import vehiculos.*
import lugares.*

object centroDeInscripcion {
	const  property inscriptos = []
	const rechazados = []
	var listaTotal = []
	var  ciudad = paris
	
	method inscribirVehiculo(vehiculo){
		if(vehiculo.puedeCompetir(ciudad)){
			self.realmenteInscribir(vehiculo)
		}else{
			rechazados.add(vehiculo)
		}
	}
	
	method realmenteInscribir(vehiculo){
		inscriptos.add(vehiculo)
	}
	
	method replanificarCarrera(nuevaCiudad){
		ciudad = nuevaCiudad
		self.verificarVehiculosNuevamente()
	}
	
	method verificarVehiculosNuevamente(){
		listaTotal = inscriptos + rechazados
		inscriptos.clear()
		inscriptos.addAll(listaTotal.filter({ vehiculo => vehiculo.puedeCompetir(ciudad)}))
		rechazados.clear()
		rechazados.addAll(listaTotal.filter({ vehiculo => !vehiculo.puedeCompetir(ciudad)}))
		listaTotal.clear()
		
	}
	
}

object carrera{
	
	var ganador
	
	method competir(){
		centroDeInscripcion.inscriptos().forEach({inscriptos => inscriptos.viajar()})
		ganador(centroDeInscripcion.inscriptos().max({autos => autos.velocidad()}))
	}
	
	method ganador(vehiculo){
		ganador=vehiculo
	}
	
	method ganador()=ganador
}
