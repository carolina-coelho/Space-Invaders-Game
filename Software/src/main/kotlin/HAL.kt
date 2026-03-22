import isel.leic.UsbPort

object HAL { // Virtualiza o acesso ao sistema UsbPort
    var lastOutput = 0

    var isInited = false
    //Inicia a classe
    fun init() {
        if (!isInited) {
            lastOutput = 0
            UsbPort.write(lastOutput)
            isInited = true
        }
    }

    // Retorna true se o bit tiver o valor lógico ‘1’
    fun isBit(mask: Int): Boolean = UsbPort.read() and mask != 0

    // Retorna os valores dos bits representados por mask presentes no UsbPort
    fun readBits(mask: Int): Int = mask and UsbPort.read()

    // Escreve nos bits representados por mask os valores dos bits correspondentes em value
    fun writeBits(mask: Int, value: Int) {
        lastOutput = mask.inv().and(lastOutput).or(value.and(mask))
        UsbPort.write(lastOutput)
    }

    // Coloca os bits representados por mask no valor lógico ‘1’
    fun setBits(mask: Int){
        lastOutput = mask.or(lastOutput)
        UsbPort.write(lastOutput)
    }



    // Coloca os bits representados por mask no valor lógico ‘0’
    fun clrBits(mask: Int) {
        lastOutput = mask.inv().and(lastOutput)
        UsbPort.write(lastOutput)
    }

}

fun main(){
    while (true){
        println(HAL.readBits(0x0001))
    }

}

