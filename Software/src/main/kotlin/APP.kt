import isel.leic.utils.Time
import java.io.File
import kotlin.random.Random
import kotlin.system.exitProcess

object APP {
    /**
     * In this module we create the space invaders' app.
     * The frame rate defined by default is 100 FPS.
     */

    //draw game consts
    private const val NULL_TARGET = ']'
    private const val INITIAL_POINTS = 0
        //*spaceship consts
    private const val SPACESHIP_INITIAL_LINE = 0
    private const val SPACESHIP_COL=1
    private const val SPACESHIP_LOCATION=0
    private const val SPACESHIP_ID=1
        //*invaders  & teams consts
    private const val LINE_TEAM_0 = 0
    private const val LINE_TEAM_1 = 1
    private const val INITIAL_COL_TEAMS = 15
    private const val EMPTY_ATTACK = ""
    private const val CHOOSE_RANDOM_TEAM=2
    private const val LIMIT_COL_INVADERS=1
    private const val CHOOSE_RANDOM_INVADER = 10
    private const val FIRST_INVADER_OF_A_TEAM_ATTACK=0

    //*cursor consts
    private const val INITIAL_CURSOR_LINE = 0
    private const val OPOSITE_CURSOR_LINE = 1
    private const val CURSOR_COL  = 0
        //*general consts
    private const val RESET = 0
    private const val CREDIT_OF_A_GAME = 1
        //*draw special chars consts
    private const val FIRST_CHAR_LOCATION  = 0
    private const val SECOND_CHAR_LOCATION = 1
    private const val DRAW_SPACESHIP_CHAR = 1 //char= 1 spaceship
    private const val DRAW_ALIEN_CHAR     = 2 //char= 2 invador(alien)
    private const val LINE_OF_SPECIAL_CHARS_AT_GAME_INIT = 1
    private const val COl_OF_SPACESHIP_AT_GAME_INIT    = 6
    private const val COl_OF_FIRST_ALIEN_AT_GAME_INIT  = 9
    private const val COL_OF_SECOND_ALIEN_AT_GAME_INIT = 11
        //credits
    private const val LOW_CREDIT = 0
    private const val DRAW_CREDITS_COl = 14
    private const val DRAW_CREDITS_LINE = 1
    private const val COIN_TO_CREDIT_CONVERT= 2
        //scores
    private const val READ_SCORE = 0
    private const val READ_NAME = 1
        //draw game constants
    private const val ORDER_TYPE_DISPLAY_FORMAT = "%02d-%s"
    private const val DRAW_GAME_NAME_LINE = 0
    private const val DRAW_GAME_NAME_COL = 0
    private const val DRAW_PLAYER_SCORE_LINE= 1
    private const val DRAW_PLAYER_SCORE_COL = 0
    private const val SCORE_DISPLAY_TIME_IN_MILIS =500
    private const val INITIAL_DISPLAY_TIME_IN_MILIS = 500
    private const val WAIT_KEY_TIME = 500
        //manut mode const
    private const val INITIAL_LINE_CURSOR_MANUT = 0
    private const val INITIAL_COL_CURSOR_MANUT = 1
    private const val OPTIONS_LINE = 1
    private const val OPTIONS_COL = 0
    private const val SHUT_DOWN_OPTION_COL = 4
    private const val SHUT_DOWN_OPTION_LINE = 0
    private const val DRAW_GAMES_COUNT_CURSOR_LINE=0
    private const val DRAW_GAMES_COUNT_CURSOR_COL=0
    private const val DRAW_COINS_INSERTED_CURSOR_LINE=1
    private const val DRAW_COINS_INSERTED_CURSOR_COL=0
        //game over const
    private const val NUMBER_OF_PINGS_GAME_OVER = 3
    private const val WRITE_GAME_OVER_COL= 3
    private const val WRITE_GAME_OVER_LINE= 0
    private const val WRITE_FINAL_GAME_POINTS_LINE=1
    private const val WRITE_FINAL_GAME_POINTS_COL = 3
    private const val LCD_ON_TIME= 450
    private const val LCD_OFF_TIME= 200
    private const val WRITE_SCORE_COL=0
    private const val WRITE_SCORE_LINE=1
    private const val START_WRITE_PLAYER_NAME_INITIAL_LINE_INTERVAL=5
    private const val START_WRITE_PLAYER_NAME_FINAL_LINE_INTERVAL=15


    // play game consts
    private const val INVADERS_ATTACK_COULD_DOWN = 750
    private const val NUMBER_OF_LINES = 2
    private const val NUMBER_OF_COL = 15
    private const val CHANGE_LINE_KEY = '*'
    private const val SHOT_KEY = '#'
    private const val REMOVE_CHAR = ' '


    //game files consts
    private const val GAMES_PLAYED_COINS_FILE = "gamesPlayed-Coins.txt"
    private const val SCORE_STATS = "scoreStats.txt"


    data class SpaceShip(
        var linePos: Int,
        var colPos: Int,
        val ship: Char,
        var target: Char = NULL_TARGET,
        var points: Int = INITIAL_POINTS
    )

    data class Invaders(
        val linePos: Int,
        var colPos: Int,
        var attack: String = "",
        var oldAttack: String = "",
        var struck: Boolean = false,
    )

    private var spaceShip: SpaceShip = SpaceShip(SPACESHIP_INITIAL_LINE, SPACESHIP_COL, ' ', NULL_TARGET, INITIAL_POINTS)

    private var team0: Invaders = Invaders(LINE_TEAM_0, INITIAL_COL_TEAMS)
    private var team1: Invaders = Invaders(LINE_TEAM_1, INITIAL_COL_TEAMS)

    enum class State { START, PLAYING, LOSE, MANUT , MANUTGAME }

    var actualState = State.START
    var newInvadorTime = RESET
    var playerName = ""
    var coin: Int  = RESET
    var credit     = RESET
    var displayScores = RESET
    var scoreStatus = mutableListOf<String>()


    fun init() {
        while (true) {
            resetGame() //por tudo no estado incial
            TUI.init()  //inicializa as dependências (de modo a não chamar o KBD e o LCD diretamente, uma vez que a entidade se encontra 2 níveis acima )
            TUI.showCursor(false)
            TUI.clearDisplay()
            coin = FileAcess.readFileGamesAndCoins(GAMES_PLAYED_COINS_FILE)[1]
            actualState = if (!TUI.isManut()) State.PLAYING else State.MANUT //está no modo manut
            scoreStatus = if(scoreStatus.isEmpty()) FileAcess.readNamesAndScore(SCORE_STATS) else scoreStatus
            ScoreDisplay.init()
            initLCDGameStart()  //inicializa a abertura do jogo
            gameInit() // Analisa a tecla premida e toma o seu comportamento
        }
    }

    fun resetGame(){
        spaceShip.linePos = SPACESHIP_INITIAL_LINE   //Inicializa a posição da linha da nave
        spaceShip.colPos  =  SPACESHIP_COL   //Inicializa a posição da coluna da nave
        team0.attack    = EMPTY_ATTACK
        team0.oldAttack = EMPTY_ATTACK
        team1.attack    = EMPTY_ATTACK
        team1.oldAttack = EMPTY_ATTACK
        team0.colPos    = INITIAL_COL_TEAMS
        team1.colPos    = INITIAL_COL_TEAMS
        newInvadorTime  = RESET
        displayScores   = RESET
    }

    //o que aparece no lcd logo no inicio
    fun initLCDGameStart() {
        TUI.setCursor(INITIAL_CURSOR_LINE, CURSOR_COL)
        TUI.writeString("Space Invaders")
        TUI.setCursor(OPOSITE_CURSOR_LINE, CURSOR_COL)
        TUI.writeString("Game")
        TUI.drawCustomChar(FIRST_CHAR_LOCATION, LINE_OF_SPECIAL_CHARS_AT_GAME_INIT, COl_OF_SPACESHIP_AT_GAME_INIT, DRAW_SPACESHIP_CHAR)
        TUI.drawCustomChar(SECOND_CHAR_LOCATION, LINE_OF_SPECIAL_CHARS_AT_GAME_INIT, COl_OF_FIRST_ALIEN_AT_GAME_INIT, DRAW_ALIEN_CHAR)
        TUI.drawCustomChar(SECOND_CHAR_LOCATION, LINE_OF_SPECIAL_CHARS_AT_GAME_INIT, COL_OF_SECOND_ALIEN_AT_GAME_INIT, DRAW_ALIEN_CHAR)
        TUI.setCursor(DRAW_CREDITS_LINE, DRAW_CREDITS_COl)
        TUI.writeBackwards("$$credit", DRAW_CREDITS_LINE)// escreve da direita para a esquerda os creditos
    }

    private fun scoreDisplayInit() {
        TUI.animateScoreDisplay() //Função responsável pela animação no estado inicial do score
    }

    private fun displayScores(){ //ecrã inicial
        TUI.clearDisplay()
        TUI.setCursor(DRAW_GAME_NAME_LINE, DRAW_GAME_NAME_COL)
        TUI.writeString("Space Invaders")
        TUI.setCursor(DRAW_PLAYER_SCORE_LINE , DRAW_PLAYER_SCORE_COL)
        TUI.writeString(String.format(ORDER_TYPE_DISPLAY_FORMAT, displayScores + 1, scoreStatus[displayScores].split(';')[READ_NAME]))//anda no array dos scores--> vai buscar os names
        TUI.writeBackwards(scoreStatus[displayScores].split(';')[READ_SCORE],DRAW_PLAYER_SCORE_LINE)//anda no array dos scores-> vai buscra os scores
        displayScores = (displayScores + 1) % scoreStatus.size
    }

    private fun gameInit() {
        var lastActionTime = System.currentTimeMillis() //variavel que guarda o tempo da ultima ação do jogador
        var displayScoresFlag = false
        if(actualState!=State.MANUTGAME) {
            while (KBD.getKey() != SHOT_KEY || credit <= LOW_CREDIT) {
                scoreDisplayInit() // Inicia a animação da exibição da pontuação

                if (TUI.isManut()) { //se estiver no modo manutenção
                    actualState = State.MANUT
                }

                if (actualState == State.MANUT) {
                    manutMode()
                    continue
                }

                if (COIN.addCoin()) {
                    credit += COIN_TO_CREDIT_CONVERT
                    TUI.clearDisplay() //renicia a tela do jogo
                    initLCDGameStart()
                    lastActionTime = System.currentTimeMillis()
                    displayScoresFlag = true //Alterna para exibir as pontuações após a inserção da moeda
                }


                val currentTime = System.currentTimeMillis() //atualiza o tempo real

                //Alterna entre exibir a pontuação e a tela inicial do jogo em intervalos de tempo definidos
                if (displayScoresFlag && currentTime >= lastActionTime + SCORE_DISPLAY_TIME_IN_MILIS) {

                    displayScores()
                    displayScoresFlag = false
                    lastActionTime = currentTime


                } else if (!displayScoresFlag && currentTime >= lastActionTime + INITIAL_DISPLAY_TIME_IN_MILIS) {
                    TUI.deleteLine(DRAW_PLAYER_SCORE_LINE)//apaga a última linha
                    initLCDGameStart()
                    displayScoresFlag = true
                    lastActionTime = currentTime
                }
            }
        }

        // Define o estado como PLAYING, se não estiver no estado de manutenção do jogo
        if(actualState!= State.MANUTGAME) actualState = State.PLAYING
        // Inicializa os pontos do jogador
        spaceShip.points = RESET

        // Limpa a tela
        TUI.clearDisplay()

        // Desenha o estado inicial do jogo
        drawGame()

        // Inicia o loop principal do jogo onde ocorrem as ações dos invasores
        gameInvaders()
    }




    fun manutMode() {
        TUI.clearDisplay()
        TUI.setCursor(INITIAL_LINE_CURSOR_MANUT, INITIAL_COL_CURSOR_MANUT)
        TUI.writeString("On Maintenace")
        TUI.setCursor(OPTIONS_LINE, OPTIONS_COL)
        TUI.writeString("*-Count #-ShutD")
        while (true) {
            val key = KBD.waitKey(TUI.DEFAULT_TIME.toLong())
            if (key == TUI.SHUT_DOWN_KEY) {
                TUI.clearDisplay()
                TUI.setCursor(SHUT_DOWN_OPTION_LINE, SHUT_DOWN_OPTION_COL)
                TUI.writeString("ShutDowm")
                TUI.setCursor(OPTIONS_LINE, OPTIONS_COL)
                TUI.writeString("5-YES   OTHER-NO")
                while (true) {
                    val key2 = KBD.waitKey(TUI.DEFAULT_TIME.toLong())
                    if (key2 == TUI.MANUT_SHUT_DOWN_ACCEPT) {
                        println(scoreStatus)
                        FileAcess.writeNewNamesAndScore(SCORE_STATS, scoreStatus)
                        exitProcess(RESET)
                    }
                    if (key2 != KBD.NONE.toChar()) {
                        HAL.clrBits(TUI.MASK_BIT_MANUT)
                        TUI.clearDisplay()
                        actualState = State.PLAYING
                        init()
                    }
                }
            }
            if (key == TUI.COUNT_KEY) {
                TUI.clearDisplay()
                TUI.setCursor(DRAW_GAMES_COUNT_CURSOR_LINE, DRAW_GAMES_COUNT_CURSOR_COL)
                TUI.writeString("Games:${FileAcess.readFileGamesAndCoins("gamesPlayed-Coins.txt")[0]}")
                TUI.setCursor(DRAW_COINS_INSERTED_CURSOR_LINE, DRAW_COINS_INSERTED_CURSOR_COL)
                TUI.writeString("Coins:${FileAcess.coinsInserted}")
                while (true) {
                    val key3 = KBD.waitKey(TUI.DEFAULT_TIME.toLong())
                    if (key3 == '#') {
                        TUI.clearDisplay()
                        TUI.setCursor(INITIAL_LINE_CURSOR_MANUT, INITIAL_COL_CURSOR_MANUT)
                        TUI.writeString("Clear counters")
                        TUI.setCursor(OPTIONS_LINE, OPTIONS_COL)
                        TUI.writeString("5-Yes  other-NO")
                        while (true) {
                            val key4 = KBD.waitKey(TUI.DEFAULT_TIME.toLong())
                            if (key4 == TUI.MANUT_SHUT_DOWN_ACCEPT) {
                                FileAcess.writeUpdateGamesAndCoins(GAMES_PLAYED_COINS_FILE, RESET, RESET)
                                manutMode()
                            }
                            if (key4 != KBD.NONE.toChar()) {
                                manutMode()
                            }
                        }
                    }
                }
            }
            if (key != KBD.NONE.toChar() && key != TUI.COUNT_KEY && key != SHOT_KEY) {
                actualState = State.MANUTGAME
                TUI.clearDisplay()
                gameInit()
            }
        }
    }

    private fun drawGame() {
        //draw line
        TUI.drawObjectInPos(spaceShip.linePos, spaceShip.colPos - 1, spaceShip.target)
        TUI.drawObjectInPos(spaceShip.linePos, spaceShip.colPos, spaceShip.ship)

        TUI.drawCustomChar(SPACESHIP_LOCATION, spaceShip.linePos, spaceShip.colPos, SPACESHIP_ID)

        //estou a alterar para null target após o disparo
        TUI.drawObjectInPos((spaceShip.linePos + 1) % NUMBER_OF_LINES, spaceShip.colPos - 1, NULL_TARGET)


        TUI.drawObjectInPos((spaceShip.linePos + 1) % NUMBER_OF_LINES, spaceShip.colPos - 1, NULL_TARGET)
        TUI.drawObjectInPos((spaceShip.linePos + 1) % NUMBER_OF_LINES, spaceShip.colPos, REMOVE_CHAR)


    }


    private fun aliensAttack() {
        newInvadorTime += INVADERS_ATTACK_COULD_DOWN //Adiciona um tempo de espera para o proximo ataque dado pela constate INVADERS_ATTACK_COULD_DOWN
        val team: Invaders = if (Random.nextInt(CHOOSE_RANDOM_TEAM) == 0) team0 else team1 //Escolhe aleatoriamente a equipa que adiciona o novo invader
        if (team.colPos == LIMIT_COL_INVADERS && team.attack.isNotEmpty() && team.attack[FIRST_INVADER_OF_A_TEAM_ATTACK] != REMOVE_CHAR) { //Condição de derrota
            if(actualState!=State.MANUTGAME) actualState = State.LOSE else init()
            ScoreDisplay.setScore(spaceShip.points)
        }

        team.oldAttack = team.attack //Atualiza o ataque antigo para otimizar o desenho no lcd

        val newChar = "${Random.nextInt(CHOOSE_RANDOM_INVADER)}"
        team.attack = newChar + team.attack

        for (i in 0 until team.oldAttack.length) {
            if (team.attack[i] != team.oldAttack[i]) {
                TUI.drawObjectInPos(team.linePos, NUMBER_OF_COL - i, team.attack[i])
            }
        }

        // Desenha os invasores que permanecem no novo ataque que permanecem na mesma posição
        for (i in team.oldAttack.length until team.attack.length) {
            TUI.drawObjectInPos(team.linePos, NUMBER_OF_COL - i, team.attack[i])
        }

        //atualiza a posição da coluna das teams
        team.colPos--
    }

    private fun userAction() {
        val team: Invaders
        val key = TUI.waitKey(WAIT_KEY_TIME.toLong())
        if (key == SHOT_KEY) {
            team = if (spaceShip.linePos == team0.linePos) team0 else team1
            if (team.attack.isNotEmpty()) {
                if (spaceShip.target == team.attack.last()) {
                    team.attack = team.attack.dropLast(1)
                    team.colPos++
                    spaceShip.points += if (team.oldAttack.isNotEmpty()) (team.oldAttack.last() - '0') + 1 else 0// '0' converte de string para INTEIRO
                    team.struck = true
                    spaceShip.target = NULL_TARGET
                    TUI.drawObjectInPos(team.linePos, team.colPos, REMOVE_CHAR)
                    TUI.drawObjectInPos(spaceShip.linePos, spaceShip.colPos - 1, NULL_TARGET)
                    ScoreDisplay.setScore(spaceShip.points)
                }
            }
        }
        //se carregarmos na tecla * o cursor muda de linha
        if (key == CHANGE_LINE_KEY) {
            spaceShip.linePos = (spaceShip.linePos + 1) % NUMBER_OF_LINES
            spaceShip.colPos = SPACESHIP_COL
            spaceShip.target = NULL_TARGET

            TUI.drawObjectInPos((spaceShip.linePos + 1) % NUMBER_OF_LINES, spaceShip.colPos, REMOVE_CHAR)
            TUI.drawCustomChar(SPACESHIP_LOCATION, spaceShip.linePos, spaceShip.colPos, SPACESHIP_ID)
            TUI.drawObjectInPos((spaceShip.linePos + 1) % NUMBER_OF_LINES, spaceShip.colPos - 1, NULL_TARGET)
        }

        if (key != KBD.NONE.toChar() && key != SHOT_KEY && key != CHANGE_LINE_KEY) {
            spaceShip.target = key
            TUI.drawObjectInPos(spaceShip.linePos, spaceShip.colPos - 1, spaceShip.target)
        }
    }

    private fun gameOver() {
            FileAcess.gamesPlayed = FileAcess.readFileGamesAndCoins(GAMES_PLAYED_COINS_FILE)[0] + 1
            FileAcess.coinsInserted = coin
            FileAcess.writeUpdateGamesAndCoins(GAMES_PLAYED_COINS_FILE, FileAcess.gamesPlayed, FileAcess.coinsInserted)
            var count = 0
            while (count <= NUMBER_OF_PINGS_GAME_OVER) {
                TUI.clearDisplay()
                TUI.setCursor(WRITE_GAME_OVER_LINE, WRITE_GAME_OVER_COL)
                TUI.writeString("*GAME OVER*")
                TUI.setCursor(WRITE_FINAL_GAME_POINTS_LINE, WRITE_FINAL_GAME_POINTS_COL)
                TUI.writeString("*Points: ${spaceShip.points}*")

                Time.sleep(LCD_ON_TIME.toLong())
                TUI.clearDisplay()
                Time.sleep(LCD_OFF_TIME.toLong())
                count++

            }
            credit -= 1
            TUI.writeString("Name: ")

            TUI.setCursor(WRITE_SCORE_LINE, WRITE_SCORE_COL)
            TUI.writeString("Score:${spaceShip.points}")

            playerName = TUI.writeLetter(START_WRITE_PLAYER_NAME_INITIAL_LINE_INTERVAL, START_WRITE_PLAYER_NAME_FINAL_LINE_INTERVAL)
            scoreStatus = FileAcess.updateScoreAndNames(scoreStatus, playerName, spaceShip.points)
            println("TESTE: $scoreStatus")

    }

    private fun gameInvaders() {
        val currentTime = System.currentTimeMillis()
        while (actualState != State.LOSE) {
            if (System.currentTimeMillis() >= currentTime + newInvadorTime) {
                aliensAttack()
            }
            userAction()
        }
        if(actualState!=State.MANUTGAME) gameOver()

    }
}
    fun main(){
        APP.init()
    }