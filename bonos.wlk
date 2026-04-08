// bono por resultados por porcentaje
object bonoPorcentaje {
	method monto(empleado) {
		return empleado.sueldoNeto() * 10 / 100
	}
}

// bono por resultados de monto fijo
object bonoMontoFijo {
	method monto(empleado) {
		return 800
	}
}

// agregar bonos por presentismo  
object bonoPresentismoNormal {
	const bonoPresentismoCompleto = 2000
	const bonoPresentismoParcial = 1000

	method monto(empleado) {
	  return if (empleado.cantidadDeFaltas() == 0) {
		bonoPresentismoCompleto
	  } else if (empleado.cantidadDeFaltas() == 1) {
		bonoPresentismoParcial
	  } else {
		0
	  }
	}
}

object bonoPresentismoAjuste {
	const bonoPresentismoCompleto = 100

  	method monto(empleado){
		return if (empleado.cantidadDeFaltas() == 0) bonoPresentismoCompleto else 0
  }
}

object bonoPresentismoDemagogico {
	const bonoPresentismoCompleto = 500
	const bonoPresentismoParcial = 300
	const netoAComparar = 18000

  	method monto(empleado){
		if (empleado.sueldoNeto() < netoAComparar){
			return bonoPresentismoCompleto
		} else {
			return bonoPresentismoParcial
		}
  	}
}

/*
 * Bono nulo: sirve para resultados y para presentismo, cuando el importe es 0 
 * (o "nada")
 */
object bonoNulo {
	method monto(empleado) {
		return 0
	} 
}

