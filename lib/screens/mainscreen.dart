import 'package:flutter/material.dart';
import 'package:hangman_game/models/hangmangame.dart';
import 'package:hangman_game/config/globals.dart';
import 'gamescreen.dart'; 

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 40),
              child: Text(
                "Hangman\nGame",
                style: TextStyle(
                  fontSize: 50,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              height: 100,
              child: Image(image: AssetImage('assets/progress_8.png')),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 40, 0, 0),
              child: ElevatedButton(
                key: const Key('new-game-button'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, 
                  shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(5) ),
                ),
                child: const Text(
                  "New Game",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white, 
                  ),
                ),
                onPressed: () async {
                  String word = await HangmanGame.getStartingWord(areWeInIntegrationTest);
                  HangmanGame game = HangmanGame(word);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GameScreen(game: game),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
