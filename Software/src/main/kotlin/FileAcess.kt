import java.io.BufferedReader
import java.io.BufferedWriter
import java.io.FileReader
import java.io.PrintWriter

object FileAcess {

    private const val INFO_BREAK = ';'
    private const val LIST_LIMIT_VALUE= 20
    private const val SCORE_INDEX=0


    /**
     * Variaveis Globais
     */

    var gamesPlayed: Int = 0
    var coinsInserted: Int = 0



    private fun createReader(fileName: String): BufferedReader {
        return BufferedReader(FileReader(fileName))
    }

    private fun createWriter(fileName: String?): PrintWriter {
        return PrintWriter(fileName!!)
    }

    fun readFileGamesAndCoins(fileName: String): Array<Int> {
        val file = BufferedReader(createReader(fileName))
        val line = file.readLine()
        for (i in line.indices) {
            if (line[i] == INFO_BREAK) {
                if (gamesPlayed < line[i - 1].code) gamesPlayed = line[i - 1].toString().toInt()
                if (coinsInserted < line[i + 1].code) coinsInserted = line[i + 1].toString().toInt()
            }
        }
        val array: Array<Int> = arrayOf(gamesPlayed, coinsInserted)
        return array
    }

    fun writeUpdateGamesAndCoins(fileName: String, games: Int, coin: Int) {
        val file = createWriter(fileName)
        file.print("$games;$coin")
        file.close()
    }

    fun writeNewNamesAndScore(fileName: String, list: MutableList<String>) {
        val file2 = createWriter(fileName)
        for (i in list) {
            file2.println(i)
        }
        file2.close()
    }

    fun updateScoreAndNames(list: MutableList<String>, name: String, newScore: Int): MutableList<String> {
        for (i in list.indices) {
            val namePoints = list[i]
            for (j in namePoints.indices) {
                if (namePoints[j] == INFO_BREAK) {
                    val score = namePoints.substring(0, j).toInt()
                    val playerName = namePoints.substring(j + 1, namePoints.length)
                    if (playerName == name) {
                        if (newScore > score) {
                            list[i] = "$score;$name"
                        }
                    }
                    break
                }
            }
        }


        val score2 = list[list.size - 1].substring(0, list[list.size - 1].indexOf(';')).toInt()
        if (list.size < LIST_LIMIT_VALUE) list.add("$newScore;$name")
        else if (list.size == LIST_LIMIT_VALUE && newScore > score2) list[list.size - 1] = "$newScore;$name"
        return list.sortedByDescending { it.split(";")[SCORE_INDEX].toInt() }.toMutableList()
    }

    fun readNamesAndScore(fileName: String): MutableList<String> {
        val file = BufferedReader(createReader(fileName))
        var line = file.readLine()
        val list = mutableListOf<String>()
        var count = 0
        while (line != null) {
            for (i in line.indices) {
                if (line[i] == INFO_BREAK) {
                    val score = line.substring(0, i).toInt()
                    val playerName = line.substring(i + 1, line.length)
                    list.add("$score;$playerName")
                    break
                }
            }
            line = file.readLine()
            count++
        }
        file.close()
        return list
    }


}


