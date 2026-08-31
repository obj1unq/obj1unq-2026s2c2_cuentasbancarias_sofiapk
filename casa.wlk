object casa {
    var cuentaParaGastos = cuentaCorriente
    var totalDeGastosDelMes = 0 // acumulador

    //getters
    method cuentaParaGastos() = cuentaParaGastos
    method totalDeGastosDelMes() = totalDeGastosDelMes

    method cuentaParaGastos(_cuentaParaGastos){
        cuentaParaGastos = _cuentaParaGastos
    }


    /*
    method depositarEn(cuenta){

    }

    method extraerEn(cuenta) {
      
    }

    method conocerSaldoDe(cuenta) {
      
    }
    */
    
    method gastar(monto) = self.cuentaParaGastos().extraer(monto)


    method cambioDeMes() {
      totalDeGastosDelMes = 0 // reinicio el mes
    }
}

object cuentaCorriente {
    var saldo = 0

    method saldo() = saldo

    method saldo(_saldo) {
        saldo = _saldo
    }

    method extraer(monto) {
      
    }

    method depositar(monto) {
      
    }
}

object cuentaMantenimiento {
    var saldo = 0
    const costoDeOperacion = 20

    method saldo() = saldo

    method saldo(_saldo) {
        saldo = _saldo
    }

    method extraer(monto) {
      
    }

    method depositar(monto) {
      
    }
}