import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, '');

  String currentPlayer = 'X';
  String winner = '';

  int xScore = 0;
  int oScore = 0;
  int draws = 0;

  void playMove(int index) {
    if (board[index] != '' || winner != '') return;

    setState(() {
      board[index] = currentPlayer;

      checkWinner();

      if (winner == '') {
        if (!board.contains('')) {
          winner = 'Draw';
          draws++;
        } else {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      }
    });
  }

  void checkWinner() {
    const winningPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winningPatterns) {
      String a = board[pattern[0]];

      if (a != '' && a == board[pattern[1]] && a == board[pattern[2]]) {
        winner = a;

        if (winner == 'X') {
          xScore++;
        } else {
          oScore++;
        }

        return;
      }
    }
  }

  void resetGame() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
    });
  }

  void resetScores() {
    setState(() {
      xScore = 0;
      oScore = 0;
      draws = 0;
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10121B),

      appBar: AppBar(
        title: const Text(
          'TIC TAC TOE',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 3),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // SCOREBOARD
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  scoreCard('PLAYER X', xScore, Colors.cyanAccent),
                  scoreCard('DRAWS', draws, Colors.white),
                  scoreCard('PLAYER O', oScore, Colors.pinkAccent),
                ],
              ),

              const SizedBox(height: 35),

              // GAME STATUS
              Text(
                winner == ''
                    ? "PLAYER $currentPlayer'S TURN"
                    : winner == 'Draw'
                    ? "IT'S A DRAW!"
                    : "PLAYER $winner WINS!",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              // GAME BOARD
              AspectRatio(
                aspectRatio: 1,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 9,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => playMove(index),

                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF202433),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Center(
                          child: Text(
                            board[index],
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                              color: board[index] == 'X'
                                  ? Colors.cyanAccent
                                  : Colors.pinkAccent,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              // RESTART BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: resetGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'RESTART GAME',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),

              TextButton(
                onPressed: resetScores,
                child: const Text(
                  'RESET SCORES',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget scoreCard(String title, int score, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(color: color)),
        const SizedBox(height: 8),
        Text(
          '$score',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
