import isel.leic.utils.Time

const val E_MASK = 0x20
const val RS_MASK = 0x40
const val CLK_REG_MASK = 0x10
const val MASK_BYTE = 0xFF

const val MASK_HIGH_NIBLE = 0b11110000
const val MASK_LOW_NIBLE = 0b00001111

const val MASK_LINE = 0
const val MASK_COL = 0

const val TOTAL_BITS = 8


object LCD { // Escreve no LCD usando a interface a 8 bits.
    private const val LINES = 2
    private const val COLS = 16 // Dimensão do display.
    private const val SERIAL_INTERFACE = true // Define se a interface é Série ou Paralela
    private const val LCD_CMD_CGRAM_ADDR = 0x40

    var cursorBlinkON:Boolean = true

    // Escreve um byte de comando/dados no LCD em paralelo
    private fun writeByteParallel(rs: Boolean, data: Int) {

        val nible0 = (data and MASK_LOW_NIBLE)
        val nible1 = (data and  MASK_HIGH_NIBLE) shr 4

        //Inicialização
        HAL.clrBits(MASK_BYTE)
        HAL.clrBits(CLK_REG_MASK)

        //Escreve a parte alta
        HAL.writeBits(MASK_LOW_NIBLE,nible1)
        HAL.setBits(CLK_REG_MASK)

        HAL.clrBits(CLK_REG_MASK)

        //Escreve a parte baixa

        HAL.writeBits(MASK_BYTE,nible0)
        HAL.setBits(CLK_REG_MASK)

        //Após os bits estarem organizados , set ENABLE AND RS
        HAL.setBits(E_MASK)

        if(rs){
            HAL.setBits(RS_MASK)
        }
        else{
            HAL.clrBits(RS_MASK)
        }
        HAL.clrBits(E_MASK)
    }

    // Escreve um byte de comando/dados no LCD em série
    private fun writeByteSerial(rs: Boolean, data: Int) {
        if(rs) SerialEmitter.send(SerialEmitter.Destination.LCD,data shl 1 or 1,9)
        else SerialEmitter.send(SerialEmitter.Destination.LCD,data shl 1 ,9)
    }
    // Escreve um byte de comando/dados no LCD
    private fun writeByte(rs: Boolean, data: Int) = if(SERIAL_INTERFACE) writeByteSerial(rs, data)  else writeByteParallel(rs, data)

    // Escreve um comando no LCD
    private fun writeCMD(data: Int) = writeByte(false,data)


    // Escreve um dado no LCD
    private fun writeDATA(data: Int){
        writeByte(true,data)
    }

    var isInited = false
    fun init() {
        SerialEmitter.init()
        if (!isInited) {
            Time.sleep(15)//Wait for more than 15 ms after VCC rises to 4.5 V

            writeCMD(0b0000110000)
            Time.sleep(5)//Wait for more than 40 ms after VCC rises to 2.7 V

            writeCMD(0b0000110000)

            Time.sleep(1)//Wait for more than 100 µs

            writeCMD(0b0000110000)//Function set, N=1
            //Function set, N=1
            writeCMD(0b0000111000)//Display off
            writeCMD(0b0000001000)//Display clear
            writeCMD(0b0000000001)//incrementaçao d(id) logo o set tem de estar a 0
            writeCMD(0b0000000110)

            writeCMD(0b0000001111)

            isInited = true
        }
    }
    // Escreve um caráter na posição corrente.
    fun write(c: Char) = writeDATA(c.code)
    // Escreve uma string na posição corrente.
    fun write(text: String) {
        for(i in text) write(i)
    }
    // Envia comando para posicionar cursor (‘line’:0..LINES-1 , ‘column’:0..COLS-1)



    fun cursor(line: Int, column: Int){
        var dataToWrite:Int
        var writeLine : Int
        var writeCol = 0x4

        if(line in 0..1 && column in 0..15) {
            if(line == 0) writeLine = 0x00 else writeLine = 0x40
            writeCol = writeLine + column
        }

        dataToWrite = 0x80 + writeCol
        writeCMD(dataToWrite)
    }

    // Envia comando para limpar o ecrã e posicionar o cursor em (0,0)
    fun clear() = writeCMD(0b00000001) //TODO ,O CURSOR DEVE IR PARA O (0,0)

    fun blinkOff(blink:Boolean) = if (!blink) writeCMD(0b0000001101) else writeCMD(0b0000001111)


    // Custom character data (5x8 pixel matrix)
    val spaceShip = intArrayOf(
        0x1E,
        0x18,
        0x1C,
        0x1F,
        0x1C,
        0x18,
        0x1E,
        0x00
    )

    val gun = intArrayOf(
        0x1E,
        0x00,
        0x1E,
        0x00,
        0x1E,
        0x00,
        0x1E,
        0x00
    )

    val invador = intArrayOf(
        0x1F,
        0x1F,
        0x15,
        0x1F,
        0x1F,
        0x11,
        0x11,
        0x00
    )

    // Function to load custom character into CGRAM
    fun createCustomChar(location: Int, charmap: IntArray) {
        val cgramAddr = LCD_CMD_CGRAM_ADDR + (location * 8)
        for (i in charmap.indices) {
            writeCMD(cgramAddr + i)
            writeDATA(charmap[i]) //escreve o que está na linha
        }
    }

    // Function to display custom character
    fun displayCustomChar(location: Int, line: Int, column: Int) {
        cursor(line, column)
        writeDATA(location) //se for o invasor é o 0 se for a nave espacial é o 1
    }

}



fun main() {
    LCD.init()
    LCD.createCustomChar(0, LCD.invador)// Create custom character at CGRAM location 0
    LCD.write("HELLO WORLD")
    LCD.cursor(0, 15)
    LCD.displayCustomChar(0, 1, 0) // Display custom character at line 1, column 0
    LCD.clear()
}

