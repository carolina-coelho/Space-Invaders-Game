import isel.leic.utils.Time
import kotlin.concurrent.timer

object COIN{

    const val COIN_MASK = 0x40

    var isInited = false
    fun init(){
        if(!isInited){
            HAL.init()
        }
        isInited = true
    }
    fun getCoin(value:Int):Boolean =
        HAL.isBit(value)

    fun addCoin():Boolean{
        if (getCoin(COIN_MASK)) {
            HAL.setBits(COIN_MASK)
            while (HAL.isBit(COIN_MASK)){

            }
            HAL.clrBits(COIN_MASK)//mudar a constante
            APP.coin+=2
            TUI.writeBackwards("$${APP.coin}", 1)
            return true
        }
        return false
    }
}

fun main(){
    //adiciona uma moeda
    COIN.init()
    COIN.getCoin(COIN.COIN_MASK)
}