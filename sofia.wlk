import categorias.*
import bonos.*

object sofia {
	var categoria = gerente
	var bonoResultado = bonoNulo
    //cant de faltas no es necesaria porque no tiene bono por presentismo

	method categoria(_categoria){ //setter de categoria
		categoria = _categoria
	}
	
	method bonoResultado() = bonoResultado //getter de bono res

	method bonoResultado(_bonoResultado){ //setter de bono res
		bonoResultado = _bonoResultado
	}

	method sueldoNeto() { //devuelve el sueldo (segun la categoria) aumentado en 30%
		return categoria.neto() * 1.3 
	}

	method sueldo() = self.sueldoNeto() + bonoResultado.monto(self)
}