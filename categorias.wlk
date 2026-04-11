object gerente {
	method neto() = 15000
}

object cadete {
  method neto() = 20000
}

object vendedor {
	const neto = 16000
	var hayAumentoPorVentas = false

	method neto() = if (hayAumentoPorVentas) neto * 1.25 else neto

	method activarAumentoPorMuchasVentas() {
		hayAumentoPorVentas = true
	} 

	method desactivarAumentoPorMuchasVentas() {
		hayAumentoPorVentas = false
	}
}

object medioTiempo {
	var categoriaBase = null

	method categoriaBase(_categoriaBase) {
	  categoriaBase = _categoriaBase
	} 

	method neto() {
	  return categoriaBase.neto() / 2
	}
}