import 'package:flutter/material.dart';
import '../bird_game.dart';

class GameOver extends StatelessWidget {
  final BirdGame game;
  const GameOver({required this.game, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.black87,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Game Over',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              Text(
                'Points: ${game.points}',
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                'Time: ${game.timeAlive.toInt()}s',
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                'Distance: ${game.distance.toInt()}',
                style: const TextStyle(color: Colors.white),
              ),
              ElevatedButton(
                onPressed: game.reset,
                child: const Text('Restart'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
