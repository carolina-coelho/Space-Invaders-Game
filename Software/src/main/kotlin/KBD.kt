import HAL.clrBits
import HAL.init
import HAL.isBit
import HAL.readBits
import isel.leic.utils.Time

/**
 * As mascaras teem como função selecionar os bits do byte
 */

const val DVAL_MASK = 0x10
const val KAK_MAX = 0x80
const val D_MASK = 0x0F //reads numb


object KBD {

    // Ler teclas. Métodos retornam ‘0’..’9’,’#’,’*’ ou NONE.

    const val NONE = 0

    val arrayOfKeys = charArrayOf('1','4','7','*','2','5','8','0','3','6','9','#',NONE.toChar(), NONE.toChar(), NONE.toChar(), NONE.toChar())

    ;

    // Inicia a classe

    var isInited = false
    fun init() {
        if(!isInited){
            HAL.init()
            //Não faz sentido inicializar a classe HAL toda.
            clrBits(KAK_MAX)
            isInited = true
        }
    }

    // Retorna de imediato a tecla premida ou NONE se não há tecla premida

    fun getKey(): Char {
        if (isBit(DVAL_MASK)){
            val ch = arrayOfKeys[readBits(D_MASK)]
            HAL.setBits(KAK_MAX)
            while (isBit(DVAL_MASK)==true) {
                Time.sleep(1)
            }
               clrBits(KAK_MAX)

            return ch
        }
        else return NONE.toChar()
    }

    // Retorna a tecla premida, caso ocorra antes do ‘timeout’ (representado em milissegundos), ou NONE

    fun waitKey(timeout: Long): Char {
        var a = NONE.toChar()
        val actualTime = Time.getTimeInMillis()
        while (Time.getTimeInMillis() < actualTime + timeout ) {
            a = getKey()
            if(a != NONE.toChar()) return a
        }
        return a
    }
}

/*
fun main() {

    while (true) {
        println(KBD.waitKey( 15*1000))
        //println(KBD.getKey())
    }
}

 */
fun main() {
    KBD.init()
    while (true) {
        val key = KBD.getKey()
        if (key != KBD.NONE.toChar()) print(key)
    }
}
