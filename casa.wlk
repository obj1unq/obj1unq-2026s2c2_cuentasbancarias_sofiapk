object casa {
    var property cuentaPredeterminada = null
    var totalDeGastosDelMes = 0 // acumulador

    //getters
    method totalDeGastosDelMes() = totalDeGastosDelMes

    method gastar(monto){
        cuentaPredeterminada.extraer(monto)
        totalDeGastosDelMes += monto
    }

    method cambioDeMes() {
      totalDeGastosDelMes = 0 // reinicio el mes
    }
}

object cuentaCorriente {
    var property saldo = 0

    method extraer(monto) {
       saldo -= monto
    }

    method depositar(monto) {
        saldo += monto
    }
}

object cuentaMantenimiento {
    var property saldo = 0
    const costoDeOperacion = 20

    method extraer(monto) {
        saldo -= monto
    }

    method depositar(monto) {
        self.validarDepósito(monto)
        saldo += ( monto - costoDeOperacion )
    }

    method validarDepósito(monto) {
        if (monto <= costoDeOperacion){
            self.error('El monto debe ser mayor al costo de operación')
        }
    }
}

object cuentaCombinada {
    var property cuentaPrimaria = null
    var property cuentaSecundaria = null


    method saldo() = self.saldoCuentaPrimaria() + self.saldoCuentaSecundaria()

    method saldoCuentaPrimaria() = 0.max( cuentaPrimaria.saldo() ) // saldo positivo de sus cuentas internas
  
    method saldoCuentaSecundaria() = 0.max(cuentaSecundaria.saldo()) // saldo positivo de sus cuentas internas

    method extraer(monto) {
        self.validarExtracción(monto)
        cuentaPrimaria.extraer( self.saldoCuentaPrimaria().min(monto) )
        cuentaSecundaria.extraer( 0.max( monto - self.saldoCuentaPrimaria() ) )
    }

    method validarExtracción(monto) {
        if ( monto > self.saldo() ) {
            self.error("No hay saldo suficiente para extracción")
        }
    }

    method depositar(monto) {
        cuentaPrimaria.depositar(monto)
    }
}