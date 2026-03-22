object SerialEmitter { // Envia tramas para os diferentes módulos Serial Receiver.

    private const val MASK_SCs = 0x02
    private const val MASK_LCDs = 0x01
    private const val MASK_SDX = 0x08
    private const val MASK_SCLK = 0x10
    private const val MASK_BIT_0 = 0x01

    enum class Destination {LCD, SCORE}
    var isInited = false
    // Inicia a classe
    fun init(){
        if(!isInited) {
            HAL.init()
            HAL.setBits(MASK_SCs)
            HAL.setBits(MASK_LCDs)
            //HAL.clrBits(MASK_SEND_BITS)
            HAL.clrBits(MASK_SCLK)
            isInited = true
        }
    }
    // Envia uma trama para o SerialReceiver identificado o destino em addr,os bits de dados em
    //‘data’ e em size o número de bits a enviar.

    fun send(addr: Destination, data: Int, size: Int) {
        var dataShift = data
        var maskToUse = 0
        if (addr == Destination.LCD) maskToUse = MASK_LCDs
        if(addr == Destination.SCORE) maskToUse = MASK_SCs
        var countParityBits = 0
        HAL.clrBits(maskToUse)
        for (i in 0 until  size){
            if((MASK_BIT_0 and dataShift) == 1){
                HAL.setBits(MASK_SDX)
                countParityBits++
            }
            else{
                HAL.clrBits(MASK_SDX)
            }
            HAL.setBits(MASK_SCLK)
            HAL.clrBits(MASK_SCLK)
            dataShift = dataShift shr 1
        }

        if(countParityBits%2!=0) HAL.setBits(MASK_SDX) else HAL.clrBits(MASK_SDX) //para evitar que se envie tramas invalidas

        HAL.setBits(MASK_SCLK)
        HAL.clrBits(MASK_SCLK)

        HAL.setBits(maskToUse)
    }
}

fun main(){
    SerialEmitter.init()
   // SerialEmitter.send(SerialEmitter.Destination.LCD,0b111010101,9)
    SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0001111,7) //SET DISPLAY OFF
}
