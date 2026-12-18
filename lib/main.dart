import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(home: GamePage()));
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  List<String> board = List.filled(9, '');
  String turn = 'X';
  List<List<int>> winLines = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];
  String winner = '';

  void checkWinner() {
    for (var line in winLines) {
      var a = board[line[0]];
      var b = board[line[1]];
      var c = board[line[2]];
      if (a != '' && a == b && b == c) {
        winner = a;
      }
    }
    if (winner == '' && !board.contains('')) {
      winner = 'Nobody';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        backgroundColor: const Color(0xFF1E1E2E),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF1E1E2E),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E1E2E),
              Color(0xFF0F2A2E),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                winner == '' ? 'Turn: $turn' : '$winner wins!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: winner == ''
                  ? (turn == 'X' ? Colors.cyan : Colors.pinkAccent)
                  : Colors.white,
                  ),
                ),
              SizedBox(
                width: 360,
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (board[index] == '' && winner == '') {
                          setState(() {
                            board[index] = turn;
                            checkWinner();
                            turn = turn == 'X' ? 'O' : 'X';
                          });
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A2A3C),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            board[index],
                            style: TextStyle(
                              fontSize: 48,
                              color: board[index] == 'X'
                                  ? Colors.cyan
                                  : Colors.pinkAccent,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  color: board[index] == 'X' ? Colors.cyan : Colors.pinkAccent,
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  setState(() {
                    board = List.filled(9, '');
                    turn = 'X';
                    winner = '';
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
