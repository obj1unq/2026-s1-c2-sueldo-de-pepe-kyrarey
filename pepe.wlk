import categorias.*
import bonos.*

object pepe {
	var categoria = gerente
	var bonoPresentismo = bonoNulo
	var bonoResultado = bonoNulo
	var cantidadDeFaltas = 0
	
	method cantidadDeFaltas(_cantidadDeFaltas) {
	  cantidadDeFaltas = _cantidadDeFaltas
	}

	method categoria(_categoria){
		categoria = _categoria
	}

	method bonoPresentismo() {
		return bonoPresentismo
	}

	method bonoPresentismo(_bonoPresentismo) {
		bonoPresentismo = _bonoPresentismo
	}
	
	method bonoResultado(){
		return bonoResultado
	}

	method bonoResultado(_bonoResultado){
		bonoResultado = _bonoResultado
	}
	
	// faltan los métodos para poder cambiar la categoria, el bono por presentismo,
	// el bono por resultados y la cantidad de faltas de Pepe. 
	
	method sueldoNeto() {
		return categoria.neto()
	}

	method sueldo() {
		return self.sueldoNeto() + self.bonoPresentismo() + self.bonoResultado()
		
		/* notar que todos los bonos entienden el mensaje monto(empleado)
		 * en este caso ¿quién es el empleado?
		 */ 
	}
	
}
