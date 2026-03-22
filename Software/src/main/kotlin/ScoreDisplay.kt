import isel.leic.utils.Time

object ScoreDisplay { // Controla o mostrador de pontuação.
    // Inicia a classe, estabelecendo os valores iniciais.

    const val NUMBER_OF_DIGITS = 6
    const val MASK_LAST_DIGIT = 10
    const val DATA_SIZE = 7

    var isInited = false
    fun init() {
        if(!isInited){
            HAL.init()
            SerialEmitter.init()
            off(true)  //SET DISPLAY OFF
            isInited = true
        }
    }


    // Envia comando para atualizar o valor do mostrador de pontuação
    fun setScore(value: Int){
        var cmd = 0b000
        var number =  value

        for (i in 0 until NUMBER_OF_DIGITS){
            val digit = number % MASK_LAST_DIGIT
            SerialEmitter.send(SerialEmitter.Destination.SCORE,digit shl 3 or cmd,7)
            number /= MASK_LAST_DIGIT
            cmd++

        }
        //UPDATES DISPLAY
        SerialEmitter.send(SerialEmitter.Destination.SCORE,0b0000110, DATA_SIZE)
        //SETS DISPLAY ON
        SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0000111,DATA_SIZE)
    }
    // Envia comando para desativar/ativar a visualização do mostrador de pontuação
    fun off(value: Boolean) {
        if(value){
            //SET DISPLAY OFF
            SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0001111,DATA_SIZE)
        }
        else{
            //SET DISPLAY ON
            SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0000111,DATA_SIZE)
        }

    }
    fun varyBars(lists: List<Int>, interval: Long) {
        for (pattern in lists) {
            SerialEmitter.send(SerialEmitter.Destination.SCORE, pattern, DATA_SIZE)
            //UPDATES DISPLAY
            SerialEmitter.send(SerialEmitter.Destination.SCORE,0b0000110, 7)
            Time.sleep(interval)
        }


    }
}

fun main() {
    SerialEmitter.init()
    ScoreDisplay.init()
    for (i in 0 until 6){
        ScoreDisplay.setScore(i)
        println(i)
        Time.sleep(3000)
    }
}