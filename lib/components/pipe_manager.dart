import 'dart:math';

import 'package:flame/components.dart';
import 'package:flappy_wings/bird_game.dart';
import 'package:flappy_wings/components/pipe.dart';
import 'package:flappy_wings/constants.dart';

class PipeManager extends Component with HasGameRef<FlappyBirdGame> {
  // UPDATE -> every second(dt)
  // Continuously spawn new pipe
  double pipeSpawnTimer = 0;

  @override
  void update(double dt) {
    // Generate new pipe at given interval
    pipeSpawnTimer += dt;
    const double pipeInterval = 2; // In seconds

    if (pipeSpawnTimer > pipeInterval) {
      pipeSpawnTimer = 0;
      spawnPipe();
    }
  }

  void spawnPipe() {
    final double screenHeight = gameRef.size.y;

    // CALCULATE PIPE HEIGHT

    // Max pipe height
    final double maxPipeHeight =
        screenHeight - groundHeight - pipeGap - minPipeHeight;

    // Height of bottom pipe => randomly select between min and max
    final double bottomPipeHeight =
        minPipeHeight + Random().nextDouble() * (maxPipeHeight - minPipeHeight);

    // Height of the top pipe
    final double topPipeHeight =
        screenHeight - groundHeight - bottomPipeHeight - pipeGap;

    // Create the bottom pipe
    final bottomPipe = Pipe(
      // position
      Vector2(gameRef.size.x, screenHeight - groundHeight - bottomPipeHeight),
      //size
      Vector2(pipeWidth, bottomPipeHeight),
      isTopPipe: false,
    );

    // Create the top pipe
    final topPipe = Pipe(
      // position
      Vector2(gameRef.size.x, 0),
      //size
      Vector2(pipeWidth, topPipeHeight),
      isTopPipe: true,
    );

    // Add both pipe to the game
    gameRef.add(bottomPipe);
    gameRef.add(topPipe);
  }
}
