import 'dart:math';

import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int playerCounter = 0;
  int computerCounter = 0;
  String choice = "❓";
  String computerChoice = "❓";
  String resultString = "";

  void Rock() {
    setState(() {
      choice = "👊";
      computerRandomChoice();
      results();
    });
  }

  void Paper() {
    setState(() {
      choice = "🖐️";
      computerRandomChoice();
      results();
    });
  }

  void Scissors() {
    setState(() {
      choice = "✌️";
      computerRandomChoice();
      results();
    });
  }

  void computerRandomChoice() {
    int randomChoice = Random().nextInt(3);
    if (randomChoice == 0) {
      computerChoice = "👊";
    } else if (randomChoice == 1) {
      computerChoice = "🖐️";
    } else {
      computerChoice = "✌️";
    }
  }

  void results() {
    setState(() {
      switch (choice + computerChoice) {
        case "👊✌️":
        case "🖐️👊":
        case "✌️🖐️":
          playerCounter++;
          resultString = "You Win!";
          break;
        case "✌️👊":
        case "👊🖐️":
        case "🖐️✌️":
          computerCounter++;
          resultString = "You Lose!";
          break;
        case "👊👊":
        case "🖐️🖐️":
        case "✌️✌️":
          resultString = "It's a Tie!";
      }
    });
  }

  void reset() {
    setState(() {
      playerCounter = 0;
      computerCounter = 0;
      choice = "❓";
      computerChoice = "❓";
      resultString = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 75),
            Text(
              "Let's Play Rock Paper Scissors",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 125),
            Text(
              "You:$choice",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 5),
            Text(
              "Computer:$computerChoice",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 70),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: Rock,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 122, 141, 247),
                  ),
                  child: Image.asset(
                    "assets/images/close-hand-emoji-hd-png-download.png",
                    height: 25,
                    width: 25,
                  ),
                ),
                ElevatedButton(
                  onPressed: Paper,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 122, 141, 247),
                  ),
                  child: Image.asset(
                    "assets/images/paper_emogi.png",
                    height: 25,
                    width: 25,
                  ),
                ),
                ElevatedButton(
                  onPressed: Scissors,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 122, 141, 247),
                  ),
                  child: Image.asset(
                    "assets/images/download.jpeg",
                    height: 25,
                    width: 25,
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
            Text(
              resultString,
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Your Score: $playerCounter",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(width: 20),
                Text(
                  "Computer Score: $computerCounter",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: reset,
              child: Image.asset(
                "assets/images/reset.jpeg",
                height: 50,
                width: 50,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
