import 'dart:async';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flappy_wings/components/background.dart';
import 'package:flappy_wings/components/bird.dart';
import 'package:flappy_wings/components/ground.dart';
import 'package:flappy_wings/components/pipe.dart';
import 'package:flappy_wings/components/pipe_manager.dart';
import 'package:flappy_wings/components/score.dart';
import 'package:flutter/material.dart';
import 'package:flappy_wings/constants.dart';

class FlappyBirdGame extends FlameGame
    with TapCallbacks, HasCollisionDetection {
  /*
  * bird
  * background
  * ground
  * pipes
  * score
  * */

  late Bird bird;
  late Background background;
  late Ground ground;
  late PipeManager pipeManager;
  late ScoreText scoreText;

  // LOAD
  @override
  FutureOr<void> onLoad() {
    // Load background
    background = Background(size);
    add(background);

    // Load bird
    bird = Bird();
    add(bird);

    // Load ground
    ground = Ground();
    add(ground);

    // Load pipes
    pipeManager = PipeManager();
    add(pipeManager);

    // Load scores
    scoreText = ScoreText();
    add(scoreText);
  }

  // TAP
  @override
  onTapDown(TapDownEvent event) {
    if (!isGameOver) {
      bird.flap();
    }
  }

  // SCORE
  int score = 0;
  void incrementScore() {
    score += 1;
  }

  // GAME OVER
  bool isGameOver = false;
  void gameOver() {
    // Prevent multiple game over trigger
    if (isGameOver) return;

    isGameOver = true;
    pauseEngine();

    // Show dialog box for user
    showDialog(
      context: buildContext!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Game Over"),
        content: Text("High score: $score"),
        actions: [
          TextButton(
            onPressed: () {
              // Pop box
              Navigator.pop(context);

              // reset game
              resetGame();
            },
            child: const Text("Restart"),
          ),
        ],
      ),
    );
  }

  void resetGame() {
    bird.position = Vector2(birdStartX, birdStartY);
    bird.velocity = 0;
    score = 0;
    isGameOver = false;
    // Remove all pipes from game
    children.whereType<Pipe>().forEach((Pipe pipe) => pipe.removeFromParent());
    resumeEngine();
  }
}
