import categorias.*
import bonos.*

object pepe {
	var categoria = gerente
	var bonoPresentismo = bonoNulo
	var bonoResultado = bonoNulo
	var cantidadDeFaltas = 0


	method categoria(_categoria){ //setter de categoria
		categoria = _categoria
	}

	method bonoPresentismo() =  bonoPresentismo //getter de bono pres

	method bonoPresentismo(_bonoPresentismo) { //setter de bono pres
		bonoPresentismo = _bonoPresentismo
	}
	
	method bonoResultado() = bonoResultado //getter de bono res

	method bonoResultado(_bonoResultado){ //setter de bono res
		bonoResultado = _bonoResultado
	}

	method cantidadDeFaltas() = cantidadDeFaltas //getter de faltas
	
	method cantidadDeFaltas(_cantidadDeFaltas) { //setter de faltas
	  cantidadDeFaltas = _cantidadDeFaltas
	}
	
	method sueldoNeto() { //devuelve el sueldo segun la categoria
		return categoria.neto() 
	}

	method sueldo() = self.sueldoNeto() + bonoPresentismo.monto(self) + bonoResultado.monto(self)
	//esta bien acceder al monto desde pepe asi?
}
