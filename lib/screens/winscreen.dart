import 'package:flutter/material.dart';
import 'package:hangman_game/models/hangmangame.dart';
import 'package:hangman_game/config/globals.dart';
import 'gamescreen.dart'; 

class WinScreen extends StatelessWidget {
  const WinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text("You Win",
                  style: TextStyle(fontSize: 50), key: Key('win-game-text')),
              const Padding(
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
              ),
              const SizedBox(
                height: 300,
                child: Image(image: AssetImage('assets/progress_8.png')),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
              ),
              ElevatedButton(
                key: const Key('new-game-btn'),
                style: ElevatedButton.styleFrom( backgroundColor: Colors.blue, shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(5))),
                child: const Text("New Game", style: TextStyle(fontSize: 20, color: Colors.white)),
                onPressed: () async {
                  String word =
                      await HangmanGame.getStartingWord(areWeInIntegrationTest);
                  HangmanGame game = HangmanGame(word);

                  // Push a new GameScreen and give it the HangmanGame instance
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GameScreen(game: game),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

