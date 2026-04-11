import bonos.*

object roque {
    const sueldoNeto = 28000
	var bonoResultado = bonoNulo

	method bonoResultado() = bonoResultado //getter de bono res

	method bonoResultado(_bonoResultado){ //setter de bono res
		bonoResultado = _bonoResultado
	}


	method sueldo() = sueldoNeto + bonoResultado.monto(self) + 9000
}