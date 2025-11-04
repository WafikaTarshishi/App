import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(Game());
}

class Game extends StatelessWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: GameScreen());
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<String> options = ['✊', '✌', '✋'];
  String player = '❓';
  String computer = '❓';
  int playerScore = 0;
  int computerScore = 0;
  String result = '';

  void play(String userOption) {
    String computerOption = options[Random().nextInt(3)];

    setState(() {
      player = userOption;
      computer = computerOption;
      result = getResult(userOption, computerOption);
    });
  }

  String getResult(String player, String computer) {
    if (player == computer) {
      return 'It is a Tie';
    } else if ((player == '✊' && computer == '✌') ||
        (player == '✌' && computer == '✋') ||
        (player == '✋' && computer == '✊')) {
      playerScore++;
      return 'You Win';
    } else {
      computerScore++;
      return 'You Lose';
    }
  }

  void resetGame() {
    setState(() {
      player = '❓';
      computer = '❓';
      playerScore = 0;
      computerScore = 0;
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Let's Play Rock-Paper-Scissors",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            SizedBox(height: 30),
            Text(
              'You: $player',
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Computer: $computer',
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: options.map((emoji) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ElevatedButton(
                    onPressed: () => play(emoji),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(20),
                      backgroundColor: Colors.lightBlueAccent,
                    ),
                    child: Text(emoji, style: TextStyle(fontSize: 30)),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 30),
            Text(
              result,
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Your Score: $playerScore    Computer Score: $computerScore',
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            SizedBox(height: 30),
            IconButton(
              onPressed: resetGame,
              icon: Icon(Icons.refresh, size: 30),
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
