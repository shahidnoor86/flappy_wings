import 'package:flame/components.dart';
import 'package:flame/text.dart';
import 'package:flappy_wings/bird_game.dart';
import 'package:flutter/material.dart';

class ScoreText extends TextComponent with HasGameRef<FlappyBirdGame> {
  ScoreText()
    : super(
        text: '0',
        textRenderer: TextPaint(
          style: TextStyle(color: Colors.grey.shade900, fontSize: 48),
        ),
      );

  // Load
  @override
  Future<void> onLoad() async {
    // Set position to lower middle
    position = Vector2(
      (gameRef.size.x - size.x) / 2,
      // Center horizontally
      gameRef.size.y - size.y - 50,
    );
  }

  // Update
  @override
  void update(double dt) {
    final newText = gameRef.score.toString();
    if (text != newText) {
      text = newText;
    }
  }
}
