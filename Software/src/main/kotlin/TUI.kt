import isel.leic.UsbPort
import isel.leic.utils.Time
import java.util.concurrent.locks.Condition
import kotlin.system.exitProcess

object TUI {
    const val DEFAULT_TIME = 100
    const val MASK_BIT_MANUT = 0x80
    const val SHUT_DOWN_KEY = '#'
    const val COUNT_KEY = '*'
    const val MANUT_SHUT_DOWN_ACCEPT = '5'
    private const val CHANGE_LETTER_KEY = '2'
    private const val BACK_LETTER_KEY = '4'
    private const val CHANGE_COL_KEY = '6'
    private const val LAST_COL = 15
    private const val STARTING_COL = 6

    fun init() {
        LCD.init()
        KBD.init()
    }

    fun write(c: Char) {
        LCD.write(c)
    }

    fun write(s: String) {
        LCD.write(s)
    }

    fun waitKey(timeout: Long):Char {
       return KBD.waitKey(timeout)
    }

    //desenha uma linha, com dois caracteres seguidos, ou seja, muda o cursor para a posição pedida como parametro e escreve-- TUI

    fun writeBackwards(text: String, line: Int) {
        var col = 15
        setCursor(line, col - text.length + 1)
        writeString(text)
    }

    fun drawObjectInPos(line: Int, col: Int, toWrite: Char) {
        LCD.cursor(line, col)
        LCD.write(toWrite)
    }

    //escreve os invasores--TUI
    fun writeLineOfCaracters( line: Int, col: Int, arrayCarac: String) {
            LCD.cursor(line, col)
            LCD.write(arrayCarac)
    }


    //char number- identifica o caractere que pretendemos criar
    //quando o char 1- spaceship
    //quando o char 2- invasor
    //location- onde ele fica guardado na memória
    fun drawCustomChar(location: Int, line: Int, col: Int, charNumber: Int) {
        if (charNumber == 1) {
            LCD.createCustomChar(location, LCD.spaceShip)
            LCD.displayCustomChar(location, line, col)
        }
        if (charNumber == 2) {
            LCD.createCustomChar(location, LCD.invador)
            LCD.displayCustomChar(location, line, col)
        }
    }

    fun isManut(): Boolean = HAL.isBit(MASK_BIT_MANUT)

    fun clearDisplay() = LCD.clear()

    fun setCursor(line: Int, col: Int) {
        LCD.cursor(line, col)
    }

    fun writeChar(c: Char) = LCD.write(c)

    // Escreve uma string na posição corrente.
    fun writeString(text: String) = LCD.write(text)

    fun showCursor(set: Boolean) = if (set) LCD.blinkOff(true) else LCD.blinkOff(false)

    fun deleteLine(line: Int){
        LCD.cursor(line,0)
        LCD.write("               ")
    }



    fun writeLetter(start: Int, end: Int):String{
        val array = arrayOf('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q',
                            'R', 'S', 'T', 'U','V', 'W', 'X', 'Y', 'Z')

        var countKey = 0
        var initCol = start
        var lastKey = ' '
        var text = ""

        showCursor(true)
        while (initCol<=end){
            var lastChar = array[countKey]
            drawObjectInPos(0, initCol, array[countKey])
            setCursor(0, initCol)
            val actualKey = KBD.waitKey(3500)
            if(actualKey == '5'){
                text+=lastChar
                break

            }
            if (actualKey == BACK_LETTER_KEY && lastKey == actualKey) { //Altera a letra e desenha a letra caso o botão seja premido.
                if(countKey>0) countKey--
                if (countKey > array.size - 1) countKey = 0 //volta ao inicio (A)
                drawObjectInPos(0, initCol, array[countKey])
            }
            if (actualKey == CHANGE_LETTER_KEY && lastKey != actualKey){ //Desenha a letra caso o botão seja premido.
                drawObjectInPos(0, initCol, array[countKey])
            }
            if (actualKey == CHANGE_LETTER_KEY && lastKey == actualKey) { //Altera a letra e desenha a letra caso o botão seja premido.
                countKey++
                if (countKey > array.size - 1) countKey = 0
                drawObjectInPos(0, initCol, array[countKey])
            }
            if (actualKey == CHANGE_COL_KEY) { //Altera a coluna ou seja escreve uma nova letra.
                lastChar = array[countKey]
                if(initCol!=15) initCol++ else{
                    text+=lastChar
                    drawObjectInPos(0, initCol, array[countKey])
                    break
                }
                countKey = 0
                drawObjectInPos(0, initCol, array[countKey])
                text+=lastChar
            }

            lastKey = actualKey
        }
        showCursor(false) //Quando acaba a escrita desativa o cursor.
        return text
    }

    fun animateScoreDisplay() {
        SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0000111, 7)
        for (pattern in 0 until 6) {
            SerialEmitter.send(SerialEmitter.Destination.SCORE, pattern, ScoreDisplay.DATA_SIZE)
            //UPDATES DISPLAY
            SerialEmitter.send(SerialEmitter.Destination.SCORE, 0b0000110, 7)
        }

        val list1 = listOf(
            0b1110000, //Eh
            0b1010001, //Ah
            0b1011010, //Bh
            0b1100011, //Ch
            0b1101100, //Dh
            0b1110101  //Eh
        )
        val list2 = listOf(
            0b0001000, //1h
            0b1011001, //Bh
            0b1100010, //Ch
            0b1101011, //Dh
            0b1110100, //Eh
            0b0001101  //1h
        )
        val list3 = listOf(
            0b1010000, //Ah
            0b1100001, //Ch
            0b1101010, //Dh
            0b1110011, //Eh
            0b0001100, //1h
            0b1010101  //Ah
        )
        val list4 = listOf(
            0b1011000, //Bh
            0b1101001, //Dh
            0b1110010, //Eh
            0b0001011, //1h
            0b1010100, //Ah
            0b1011101  //Bh
        )
        val list5 = listOf(
            0b1100000, //Ch
            0b1110001, //Eh
            0b0001010, //1h
            0b1010011, //Ah
            0b1011100, //Bh
            0b1100101  //Ch
        )
        val list6 = listOf(
            0b1101000, //Dh
            0b0001001, //1h
            0b1010010, //Ah
            0b1011011, //Bh
            0b1100100, //Ch
            0b1101101  //Dh
        )

            ScoreDisplay.varyBars(list1, 20) //0.2 ms
            ScoreDisplay.varyBars(list2, 20) //0.2 ms
            ScoreDisplay.varyBars(list3, 20) //0.2 ms
            ScoreDisplay.varyBars(list4, 20) //0.2 ms
            ScoreDisplay.varyBars(list5, 20) //0.2 ms
            ScoreDisplay.varyBars(list6, 20) //0.2 ms
        }

}






fun main() {
    TUI.setCursor(0,15)
    var actualLine= 0
    var actualCol = 15
    TUI.init()
    TUI.writeLetter(6,15)

    while (true) {
        val a = KBD.waitKey(1000)

        if(a == '#') {
            if(actualLine==0) {
                TUI.setCursor(1,actualCol)
                actualLine=1
            }
            else {
                TUI.setCursor(0, actualCol)
                actualLine = 0
            }
        }
        if(a == '*'){
            TUI.clearDisplay()
        }
        if(a!=KBD.NONE.toChar() && a!='#' && a!='*') TUI.write(a)
    }


}


//LCD.write()