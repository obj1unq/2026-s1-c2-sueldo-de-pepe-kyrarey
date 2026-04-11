import bonos.*

object ernesto {
	var bonoPresentismo = bonoNulo
	const cantidadDeFaltas = 0 //ernesto no falta
    var compañero = null


	method bonoPresentismo() =  bonoPresentismo 

	method bonoPresentismo(_bonoPresentismo) {
		bonoPresentismo = _bonoPresentismo
	}	

	method cantidadDeFaltas() = cantidadDeFaltas  
	//sin setter porque ernesto no falta
	
	method sueldoNeto() {
        return compañero.sueldoNeto()
    }

    method compañero(_compañero) {
    	compañero = _compañero 
    }

	method sueldo() = self.sueldoNeto() + bonoPresentismo.monto(self)
}