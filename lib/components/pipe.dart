import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_wings/bird_game.dart';
import 'package:flappy_wings/constants.dart';

class Pipe extends SpriteComponent
    with CollisionCallbacks, HasGameRef<FlappyBirdGame> {
  // Detertmine pipe is top or bottom
  final bool isTopPipe;

  // Score
  bool scored = false;

  Pipe(Vector2 position, Vector2 size, {required this.isTopPipe})
    : super(position: position, size: size);

  // LOAD
  @override
  Future<void> onLoad() async {
    // Load sprite image
    sprite = await Sprite.load(isTopPipe ? "pipe_top.png" : "pipe_bottom.png");

    // Add a hit box
    add(RectangleHitbox());
  }

  // UPDATE
  @override
  void update(double dt) {
    // Scroll pipe to left
    position.x -= groundScrollingSpeed * dt;

    // Check if bird has passed the pipe
    if (!scored && position.x + size.x < gameRef.bird.position.x) {
      scored = true;

      // Only increment for top pipes to avoid double counting
      if (isTopPipe) {
        gameRef.incrementScore();
      }
    }

    // Remove pipe if it goes off screen
    if (position.x + size.x <= 0) {
      removeFromParent();
    }
  }
}
