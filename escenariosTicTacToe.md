
  
  # Historia 1: Inicio del Juego
 

  Scenario: Iniciar una nueva partida
    Given que el jugador inicia una nueva partida
    When el juego se carga
    Then el tablero debe mostrarse como una cuadrícula vacía de 3x3
    And debe mostrarse la opción para elegir entre "X" y "O"

  Scenario: Mostrar turno inicial
    Given que el jugador selecciona jugar como "X"
    When la partida inicia
    Then el turno actual debe mostrarse como "X"

  
  # Historia 2: Realizar un Movimiento
 

  Scenario: Colocar una marca en una casilla vacía
    Given que el tablero está vacío
    And es el turno del jugador "X"
    When el jugador hace clic en una casilla vacía
    Then la casilla debe mostrar la marca "X"

  Scenario: Cambiar turno después de un movimiento válido
    Given que el jugador "X" ha realizado un movimiento válido
    When el movimiento finaliza
    Then el turno debe cambiar al jugador "O"

  Scenario: No permitir marcar una casilla ocupada
    Given que una casilla ya contiene una "X"
    When el jugador intenta marcar esa misma casilla
    Then el movimiento no debe ser permitido
    And el turno no debe cambiar

  
  # Historia 3: Determinación de Ganador
  

  Scenario: Ganar completando una fila
    Given que el jugador "X" tiene dos marcas en la misma fila
    When el jugador "X" coloca la tercera marca en esa fila
    Then el sistema debe declarar al jugador "X" como ganador

  Scenario: Ganar completando una columna
    Given que el jugador "O" tiene dos marcas en la misma columna
    When el jugador "O" coloca la tercera marca en esa columna
    Then el sistema debe declarar al jugador "O" como ganador

  Scenario: Ganar completando una diagonal
    Given que el jugador "X" tiene dos marcas en una diagonal
    When el jugador "X" coloca la tercera marca en la diagonal
    Then el sistema debe declarar al jugador "X" como ganador

  Scenario: Declarar empate
    Given que todas las casillas del tablero están llenas
    And no existe un ganador
    When se realiza el último movimiento
    Then el sistema debe declarar el juego como empate

  
  # Historia 4: Reiniciar el Juego
  

  Scenario: Reiniciar el tablero
    Given que una partida está en curso o finalizada
    When el jugador presiona el botón de reinicio
    Then el tablero debe quedar vacío

  Scenario: Elegir símbolos tras reiniciar
    Given que el juego fue reiniciado
    When el jugador inicia una nueva partida
    Then debe poder seleccionar nuevamente entre "X" y "O"

  
  # Historia 5: Interfaz de Usuario Intuitiva
  

  Scenario: Mostrar tablero visible y delimitado
    Given que el juego está activo
    Then el tablero debe ser claramente visible
    And las casillas deben estar bien delimitadas

  Scenario: Mostrar estado del juego
    Given que la partida está en progreso
    Then debe mostrarse claramente el turno actual
    And el estado del juego

 
  # Historia 6: Multijugador Local


  Scenario: Alternar turnos entre jugadores locales
    Given que el jugador "X" realizó un movimiento
    When el movimiento finaliza
    Then el turno debe pasar al jugador "O"

  
  # Historia 7: Juego contra la Computadora (IA)


  Scenario: La IA realiza un movimiento válido
    Given que el jugador humano ha realizado su movimiento
    When es el turno de la computadora
    Then la IA debe marcar una casilla vacía

  Scenario: Seleccionar dificultad de la IA
    Given que el jugador selecciona jugar contra la computadora
    When elige una dificultad
    Then el juego debe ajustar el comportamiento de la IA según la dificultad seleccionada
