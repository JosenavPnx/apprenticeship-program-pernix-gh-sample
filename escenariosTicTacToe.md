# Story 1: Game Start

Scenario: Start a new game
  Given the player starts a new game
  When the game loads
  Then the board must be displayed as an empty 3x3 grid
  And the option to choose between "X" and "O" must be shown

Scenario: Show initial turn
  Given the player selects to play as "X"
  When the game starts
  Then the current turn must be shown as "X"


# Story 2: Make a Move

Scenario: Place a mark in an empty cell
  Given player "X" has made a valid move and the board is empty
  And it is player "X"'s turn
  When the player clicks on an empty cell
  Then the cell must display the mark "X" and the turn must change to player "O"

Scenario: Do not allow marking an occupied cell
  Given a cell already contains an "X"
  When the player tries to mark that same cell it must display "Cell occupied"
  Then the move must not be allowed
  And the turn must not change


# Story 3: Winner Determination

Scenario: Win by completing a row
  Given player "X" has two marks in the same row
  When player "X" places the third mark in that row
  Then the system must declare player "X" as the winner with the message "Player 'X' has won"

Scenario: Declare a draw
  Given all board cells are filled
  And there is no winner
  When the last move is made
  Then the system must declare the game as a draw


# Story 4: Restart the Game

Scenario: Reset the board
  Given a game is in progress or finished
  When the player presses the reset button
  Then the board must be cleared and display "The board has been reset"

Scenario: Choose symbols after restart
  Given the game was restarted
  When the player starts a new game
  Then they must be able to select again between "X" and "O"


# Story 5: Intuitive User Interface

Scenario: Display visible and delimited board
  Given the game is active
  Then the board must be clearly visible
  And the cells must be well defined


# Story 6: Local Multiplayer

Given the player has selected the local multiplayer mode
When both players click on boxes to place their marks
Then the grid must correctly display the marks for "X" and "O"
And the turn must alternate between players after each move
And the scoreboard must show the game state for both players


# Story 7: Play Against the Computer (AI)

Scenario: The AI makes a valid move
  Given the human player has made their move
  When it is the computer's turn
  Then the AI must mark an empty cell

Scenario: Select AI difficulty
  Given the player selects to play against the computer
  When they choose a difficulty
  Then the game must adjust the AI behavior according to the selected difficulty
